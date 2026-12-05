local function printable(barcode, len)
  local segments = {}

  for i = 1, #barcode, len do
    local s = barcode:sub(i, i + len - 1)
    table.insert(segments, s .. string.rep("?", len - #s))
  end

  for i = 1, len do
    local current = "?"
    for _, s in pairs(segments) do
      local val = s:sub(i, i)
      if current == "?" then
        current = val
      elseif current ~= val and val ~= "?" then
        return false
      end
    end
  end

  return true
end

local function min_instructions(barcode)
  for i = 1, #barcode do
    if printable(barcode, i) then
      return i
    end
  end

  return #barcode
end

-- tests 
assert(min_instructions("rgbrgbrgbr") == 3)
assert(min_instructions("?rv") == 2)
assert(min_instructions("o??v???y") == 5)
assert(min_instructions("??bg?v??") == 4)
assert(min_instructions("??b?????") == 1)
assert(min_instructions("???") == 1)

local barcodes = {}
for line in io.lines() do
  table.insert(barcodes, line)
end

-- part 1
local sum = 0
for _, barcode in ipairs(barcodes) do
  sum = sum + min_instructions(barcode)
end

print("Part 1:", sum)

-- part 2
assert(min_instructions("rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r") == 16)

print("Part 2", min_instructions(table.concat(barcodes, "")))
