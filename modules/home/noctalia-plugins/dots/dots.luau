--!nonstrict
local M = {}

M.faint = "outline_variant"

-- art: one string per row, one character per dot. fills: character -> color role.
-- Characters without a fill stay empty.
function M.draw(art, pitch, fills)
  local rows = {}
  for y, line in ipairs(art) do
    local cells = {}
    for x = 1, #line do
      cells[x] = ui.box({ width = pitch, height = pitch, radius = pitch / 2, fill = fills[line:sub(x, x)] })
    end
    rows[y] = ui.row({ gap = 0 }, cells)
  end
  return ui.column({ gap = 0 }, rows)
end

-- Draws now with the last known value, then again on every change.
function M.follow(key, render)
  noctalia.state.watch(key, render)
  local value = noctalia.state.get(key)
  if value ~= nil then
    render(value)
  end
end

return M
