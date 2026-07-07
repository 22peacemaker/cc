local state = { x = 0, y = 0, z = 0, dir = 0 } -- 0=N, 1=E, 2=S, 3=W

local function turnLeft()
    turnLeft();
    state.dir = (state.dir + 3) % 4
end
local function turnRight()
    turnRight(); state.dir = (state.dir + 1) % 4
end

local function face(dir)
    while state.dir ~= dir do
        -- Determine shortest turn
        local r = (dir - state.dir) %4
        if r == 1 then turnRight() else turnLeft() end
    end
end

local function forward()
    if not turtle.forward() then return false end
    if state.dir == 0 then state.z = state.z - 1
    elseif state.dir == 1 then state.x = state.x + 1
    elseif state.dir == 2 then state.z = state.z + 1
    else state.x = state.x - 1 end
    return true
end

local function up()
    if not turtle.up() then return false end
    state.y = state.y + 1; return true
end

local function down()
    if not turtle.down() then return false end
    state.y = state.y - 1; return true
end