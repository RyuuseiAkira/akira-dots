--!nonstrict
local dots = require("./dots.luau")

local WIFI = {
  "..22222..",
  ".2.....2.",
  "2..111..2",
  "...1.1...",
  ".........",
  "....0....",
}
local WIRED = {
  "#######",
  "#.....#",
  "#.#.#.#",
  "#.#.#.#",
  "###0###",
}
local SHIELD = {
  "##.##",
  "#####",
  "#####",
  ".###.",
  "..#..",
}
local LIT, DIM = "on_surface", dots.faint

dots.follow("network", function(net)
  local up = net.kind ~= "none"
  local icon
  if net.kind == "wired" then
    icon = dots.draw(WIRED, 2, { ["#"] = LIT, ["0"] = "primary" })
  else
    icon = dots.draw(WIFI, 2, {
      ["0"] = up and "primary" or DIM,
      ["1"] = up and net.signal >= 35 and LIT or DIM,
      ["2"] = up and net.signal >= 65 and LIT or DIM,
    })
  end

  local icons = { icon }
  local tooltip = up and net.name or "Not connected"
  if net.kind == "wifi" then
    tooltip ..= ", signal " .. net.signal .. "%"
  end
  if net.vpn ~= "" then
    table.insert(icons, dots.draw(SHIELD, 2, { ["#"] = LIT }))
    tooltip ..= "\nVPN: " .. net.vpn
  end
  barWidget.render(ui.row({ gap = 8, align = "center" }, icons))
  barWidget.setTooltip(tooltip)
end)
