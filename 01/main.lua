local buckets = {}

for line in io.lines() do
  local value = tonumber(line)
  if value == nil then
    error("bad value")
  end
  if buckets[value] ~= nil then
    buckets[value] = buckets[value] + 1
  else
    buckets[value] = 1
  end
end

local K = 3

function topk_insert(t, item, lt)
  table.insert(t, item)

  -- inplace insertion sort
  for i = #t - 1, 1, -1 do
    local left = t[i]
    local right = t[i+1]

    if lt(left, right) then
      t[i] = right
      t[i+1] = left
    else
      break
    end
  end

  -- prune table to K
  if #t > K then
    for i = #t, K + 1, -1 do
      t[i] = nil
    end
  end
end

local topk = {}
local bottomk = {}

for k, v in pairs(buckets) do
  local item = {value = k, count = v}
  topk_insert(topk, item, function(l, r) return l.count < r.count end)
  topk_insert(bottomk, item, function(l, r) return l.count > r.count end)
end

local topk_solution = 1

print("== topk ==")
for i, val in ipairs(topk) do
  print(i, val.value, val.count)
  topk_solution = topk_solution * val.value
end

print("== solution ==")
print(topk_solution)

local bottomk_solution = 1

print("== bottomk ==")
for i, val in ipairs(bottomk) do
  print(i, val.value, val.count)
  bottomk_solution = bottomk_solution * val.value
end

print("== solution ==")
print(bottomk_solution)
