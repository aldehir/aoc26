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
local topk = {}

for k, v in pairs(buckets) do
  table.insert(topk, {value = k, count = v})

  -- inplace insertion sort
  for i = #topk - 1, 1, -1 do
    local left = topk[i]
    local right = topk[i+1]

    if left.count < right.count then
      topk[i] = right
      topk[i+1] = left
    else
      break
    end
  end

  -- prune table to K
  if #topk > K then
    for i = #topk, K + 1, -1 do
      topk[i] = nil
    end
  end
end

local solution = 1

print("== topk ==")
for i, val in ipairs(topk) do
  print(i, val.value, val.count)
  solution = solution * val.value
end

print("== solution ==")
print(solution)
