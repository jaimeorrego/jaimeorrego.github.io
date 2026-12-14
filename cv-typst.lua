-- PDF (Typst) only: titles in bold, labels separated by " · " in italics.
if not FORMAT:match("typst") then return {} end

local function has(el, c)
  for _, k in ipairs(el.classes) do if k == c then return true end end
  return false
end

function Span(el)
  if has(el, "ttl") then
    return pandoc.Strong(el.content)
  end
  if has(el, "tag") then
    local out = pandoc.List({pandoc.Str(" · ")})
    out:insert(pandoc.Emph(el.content))
    return out
  end
end

function Link(el)
  if has(el, "tag-link") then
    el.classes = {}
    local out = pandoc.List({pandoc.Str(" · ")})
    out:insert(pandoc.Emph({el}))
    return out
  end
end
