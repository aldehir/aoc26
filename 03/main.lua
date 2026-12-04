local grid = {}
local trees = {}

for line in io.lines() do
  local row = {}
  for i = 1, #line do
    if line:sub(i, i) == "#" then
      row[i] = true
      table.insert(trees, {y = #grid + 1, x = i})
    end
  end
  table.insert(grid, row)
end

local function all_trees(g, points)
  for _, p in ipairs(points) do
    if p.x < 1 or p.x > #g or p.y < 1 or p.y > #g then
      return false
    end
    if g[p.y][p.x] == nil then
      return false
    end
  end
  return true
end

local function probe(g, t1, t2)
  local dx = t2.x - t1.x
  local dy = t2.y - t1.y
  return all_trees(g, {
    {y = t1.y,           x = t1.x},
    {y = t1.y + dy,      x = t1.x + dx},
    {y = t1.y + dy + dx, x = t1.x + dx - dy},
    {y = t1.y + dx,      x = t1.x - dy},
  })
end

local aligned = 0
local rotated = 0

for i = 1, #trees do
  for j = i + 1, #trees do
    local t1 = trees[i]
    local t2 = trees[j]

    if t2.x > t1.x and t2.y == t1.y and probe(grid, t1, t2) then
      aligned = aligned + 1
    end

    if t2.x > t1.x and t2.y >= t1.y and probe(grid, t1, t2) then
      rotated = rotated + 1
    end
  end
end

print("Part 1:", aligned)
print("Part 2:", rotated)
