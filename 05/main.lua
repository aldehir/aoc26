local function parse(s)
  local pos = 1

  local function numeric()
    local op, num, next_pos = s:match("^%s*%[([*/]?)(%d+)%]()", pos)
    if next_pos ~= nil then
      if op == "" then op = "append" end
      pos = next_pos
      return { op = op, num = tonumber(num) }
    end
  end

  local function replace()
    local search, repl, next_pos = s:match("^%s*%[(%d+)->(%d+)%]()", pos)
    if next_pos ~= nil then
      pos = next_pos
      return { op = "sub", search = search, replacement = repl }
    end
  end

  local function oct()
    local next_pos = s:match("^%s*%[oct%]()", pos)
    if next_pos ~= nil then
      pos = next_pos
      return { op = "oct" }
    end
  end

  local function bksp()
    local next_pos = s:match("^%s*%[bksp%]()", pos)
    if next_pos ~= nil then
      pos = next_pos
      return { op = "bksp" }
    end
  end

  local fns = {numeric, replace, oct, bksp}
  local buttons = {}

  while pos <= #s do
    for _, fn in ipairs(fns) do
      local btn = fn()
      if btn then table.insert(buttons, btn) end
    end
  end

  return buttons
end

local function print_button(btn)
  if btn.op:match("[/*]") then
    print(btn.op .. " " .. btn.num)
  elseif btn.op == "append" then
    print("append " .. btn.num)
  elseif btn.op == "sub" then
    print("sub " .. btn.search .. " -> " .. btn.replacement)
  elseif btn.op == "oct" then
    print("oct")
  elseif btn.op == "bksp" then
    print("bksp")
  end
end

local function exec(val, btn)
  if btn.op == "append" then
    if val == 0 then
      return btn.num
    end
    return tonumber(tostring(val) .. btn.num)
  elseif btn.op == "*" then
    return val * btn.num
  elseif btn.op == "/" then
    return math.floor(val / btn.num)
  elseif btn.op == "sub" then
    local newval, _ = tostring(val):gsub(btn.search, btn.replacement)
    return tonumber(newval)
  elseif btn.op == "oct" then
    return tonumber(string.format("%o", val))
  elseif btn.op == "bksp" then
    local valstr = tostring(val)
    if #valstr == 1 then
      return 0
    end
    return tonumber(valstr:sub(1, #valstr - 1))
  end
end

-- tests
assert(exec(0, {op = "append", num = 9}) == 9)
assert(exec(2, {op = "append", num = 9}) == 29)
assert(exec(10, {op = "*", num = 9}) == 90)
assert(exec(90, {op = "/", num = 9}) == 10)
assert(exec(101, {op = "sub", search = "1", replacement = "8"}) == 808)
assert(exec(808, {op = "bksp"}) == 80)
assert(exec(123, {op = "oct"}) == 173)

local buttons = parse(io.read())

-- part 1
local results = {}
local stack = {{0, 0}}

while #stack > 0 do
  local depth, val = table.unpack(table.remove(stack))

  if depth == 3 then
    results[val] = 1
  else
    for _, btn in ipairs(buttons) do
      table.insert(stack, {depth + 1, exec(val, btn)})
    end
  end
end

local sum = 0
for k, _ in pairs(results) do
  sum = sum + k
end

print("Part 1: " .. sum)

-- part 2
results = {}
stack = {0}

while #stack > 0 do
  local val = table.remove(stack)

  for _, btn in ipairs(buttons) do
    local newval = exec(val, btn)
    if newval <= 9999 and not results[newval] then
      results[newval] = 1
      table.insert(stack, newval)
    end
  end
end

sum = 0
for k, _ in pairs(results) do
  sum = sum + k
end

print("Part 2: " .. sum)
