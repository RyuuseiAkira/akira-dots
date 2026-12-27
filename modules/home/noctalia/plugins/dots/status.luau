--!nonstrict
local tick = 0
local networkChanged = true

local function nmcli(args, done)
  noctalia.runAsync({ "env", "LC_ALL=C", "nmcli", "-t", "-f", table.unpack(args) }, function(result)
    done(result.exitCode == 0 and result.stdout or "")
  end)
end

local LINKS = { ["802-11-wireless"] = "wifi", ["802-3-ethernet"] = "wired", gsm = "wired" }
local VPNS = { vpn = true, wireguard = true, tun = true }

local function readNetwork()
  nmcli({ "TYPE,STATE,NAME", "connection", "show", "--active" }, function(out)
    local net = { kind = "none", name = "", signal = 100, vpn = "" }
    for line in out:gmatch("[^\n]+") do
      local kind, state, name = line:match("^([^:]*):([^:]*):(.*)$")
      if state == "activated" then
        name = name:gsub("\\(.)", "%1") -- nmcli escapes ":" and "\"
        if VPNS[kind] then
          net.vpn = name
        elseif LINKS[kind] and net.kind == "none" then
          net.kind, net.name = LINKS[kind], name
        end
      end
    end
    if net.kind ~= "wifi" then
      noctalia.state.set("network", net)
      return
    end
    nmcli({ "IN-USE,SIGNAL", "device", "wifi", "list", "--rescan", "no" }, function(list)
      net.signal = tonumber(list:match("%*:(%d+)")) or 100
      noctalia.state.set("network", net)
    end)
  end)
end

local function readBluetooth()
  noctalia.runAsync({
    "busctl", "--system", "--auto-start=no", "--json=short", "call",
    "org.bluez", "/", "org.freedesktop.DBus.ObjectManager", "GetManagedObjects",
  }, function(result)
    local reply = result.exitCode == 0 and noctalia.json.decode(result.stdout)
    local on, names = false, {}
    for _, object in pairs(reply and reply.data[1] or {}) do
      local adapter, device = object["org.bluez.Adapter1"], object["org.bluez.Device1"]
      if adapter and adapter.Powered.data then
        on = true
      end
      if device and device.Connected.data then
        table.insert(names, device.Alias.data)
      end
    end
    table.sort(names)
    noctalia.state.set("bluetooth", { on = on, names = table.concat(names, ", ") })
  end)
end

local function readBattery()
  local base = "/sys/class/power_supply/"
  local function read(name, key)
    return (noctalia.readFile(base .. name .. "/" .. key) or ""):match("^%s*(.-)%s*$")
  end
  -- shortcut: first system battery only, average them if a two-battery laptop ever runs this
  for _, name in ipairs(noctalia.listDir(base) or {}) do
    if read(name, "type") == "Battery" and read(name, "scope") ~= "Device" then
      noctalia.state.set("battery", {
        present = true,
        percent = tonumber(read(name, "capacity")) or 0,
        status = read(name, "status"),
      })
      return
    end
  end
  noctalia.state.set("battery", { present = false, percent = 0, status = "" })
end

function update()
  -- nmcli prints several lines per change, so they are collected into one read per second.
  if networkChanged or tick % 15 == 0 then
    networkChanged = false
    readNetwork()
  end
  if tick % 5 == 0 then
    readBluetooth()
    readBattery()
  end
  tick += 1
end

noctalia.setUpdateInterval(1000)
noctalia.runStream("exec nmcli monitor", function()
  networkChanged = true
end)
