--!nonstrict
local dots = require("./dots.luau")

dots.follow("battery", function(battery)
  barWidget.setVisible(battery.present)
  if not battery.present then
    return
  end

  local charging = battery.status == "Charging"
  local low = battery.percent <= 20 and not charging
  local full = math.ceil(battery.percent / 10)
  local cells = ""
  for i = 1, 10 do
    -- While charging, the dot being filled is the accent.
    cells ..= i < full and "#" or i > full and "o" or charging and "0" or "#"
  end

  barWidget.render(ui.row({ gap = 8, align = "center" }, {
    dots.draw({ cells:sub(1, 5), cells:sub(6, 10) }, 4, {
      ["#"] = low and "error" or "on_surface",
      ["0"] = "primary",
      o = dots.faint,
    }),
    ui.label({ text = battery.percent .. "%", color = low and "error" or "on_surface" }),
  }))
  barWidget.setTooltip("Battery: " .. battery.percent .. "%, " .. battery.status:lower())
end)
