local distances = {
  r = { r = 6, o = 1, y = 2, g = 3, b = 4, v = 5 },
  o = { r = 5, o = 6, y = 1, g = 2, b = 3, v = 4 },
  y = { r = 4, o = 5, y = 6, g = 1, b = 2, v = 3 },
  g = { r = 3, o = 4, y = 5, g = 6, b = 1, v = 2 },
  b = { r = 2, o = 3, y = 4, g = 5, b = 6, v = 1 },
  v = { r = 1, o = 2, y = 3, g = 4, b = 5, v = 6 },
}

local program = io.read()


-- part 1
local dist = 0

local curr = "r"
for i = 1, #program do
  local next = program:sub(i, i)
  dist = dist + distances[curr][next]
  curr = next
end

print("Part 1:", dist)

-- part 2

local budget = { r = 0, o = 0, y = 0, g = 0, b = 0, v = 0 }

for i = 1, #program do
  local wp = program:sub(i, i)
  budget[wp] = budget[wp] + 1
end

curr = "r"
dist = 0

while true do
  -- find the best waypoint
  local best = { waypoint = nil, distance = 0 }
  for wp, remaining in pairs(budget) do
    if remaining > 0 and distances[curr][wp] > best.distance then
      best = { waypoint = wp, distance = distances[curr][wp] }
    end
  end

  -- check if we reached the end
  if best.waypoint == nil then
    break
  end

  curr = best.waypoint
  dist = dist + best.distance
  budget[best.waypoint] = budget[best.waypoint] - 1
end

print("Part 2:", dist)
