--!nonstrict
local dots = require("./dots.luau")

local RUNE = {
  "..##.",
  "#.#.#",
  ".###.",
  "..0..",
  ".###.",
  "#.#.#",
  "..##.",
}

dots.follow("bluetooth", function(bt)
  local lit = bt.on and "on_surface" or dots.faint
  local connected = bt.names ~= ""
  barWidget.render(dots.draw(RUNE, 2, { ["#"] = lit, ["0"] = connected and "primary" or lit }))
  barWidget.setTooltip("Bluetooth: " .. (connected and bt.names or bt.on and "on" or "off"))
end)
