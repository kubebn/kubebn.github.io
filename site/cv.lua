-- Turns the "Company | dates | place" line under each job title into layout:
-- dates go into the heading (shown in the left column), the rest stays below.
local function split(text)
  local parts = {}
  for part in (text .. " | "):gmatch("(.-) | ") do
    parts[#parts + 1] = part
  end
  return parts
end

function Pandoc(doc)
  for i, block in ipairs(doc.blocks) do
    if block.t == "Header" and block.level == 3 then
      local line = doc.blocks[i + 1]
      local parts = split(pandoc.utils.stringify(line))
      if #parts ~= 3 then
        error("Expected 'Company | dates | place' under '" .. pandoc.utils.stringify(block) .. "'")
      end
      local company, dates, place = parts[1], parts[2], parts[3]
      block.content:extend({ pandoc.Space(), pandoc.Span(dates, { class = "dates" }) })
      doc.blocks[i + 1] = pandoc.Div(
        pandoc.Para(company .. " · " .. place),
        { class = "company" }
      )
    end
  end
  return doc
end
