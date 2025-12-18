local allowed = {} -- key -> true

local function key(x,y,z) return x.."|"..y.."|"..z end
local function allow(x,y,z) allowed[key(x,y,z)] = true end
local function isAllowed(x,y,z) return allowed[key(x,y,z)] == true end
