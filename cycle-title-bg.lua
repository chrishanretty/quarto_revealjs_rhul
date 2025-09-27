-- cycle-title-bg.lua
--[[
colours are brick, almond, green, purple, lightblue, lightgreen
--]]

local colors = { "#eb641e", "#fff1df", "#00b585", "#1fd7fa", "#cced2b" }
local i = 0

function Header(el)
    if el.level == 1 then
      table.insert(el.classes, "inverse")
      i = i + 1
      local col = colors[(i - 1) % #colors + 1]
      el.attributes["data-background-color"] = col
      el.attributes["data-background-image"] = 'resources/stipple.svg'
      el.attributes["data-background-size"] = '100px 100px'
      el.attributes["data-background-repeat"] = 'repeat'
      el.attributes["footer"] = 'false'
    end
    return el
end
