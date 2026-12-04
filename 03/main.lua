local grid = {}

for line in io.lines() do
  local row = {}
  for i = 1, #line do
    if line:sub(i, i) == "#" then
      row[i] = true
    end
  end
  table.insert(grid, row)
end

local function probe(g, y, x1, x2)
  if g[y][x1] == nil then
    return false
  elseif g[y][x2] == nil then
    return false
  end

  local dist = x2 - x1
  if y + dist > #g then
    return false
  elseif g[y + dist][x1] == nil then
    return false
  elseif g[y + dist][x2] == nil then
    return false
  end

  return true
end

local size = #grid
local count = 0

for y = 1, size do
  for x1 = 1, size do
    for x2 = x1 + 1, size do
      if probe(grid, y, x1, x2) then
        count = count + 1
      end
    end
  end
end

print("Part 1:", count)
