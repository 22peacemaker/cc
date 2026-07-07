require "ars_apparatus_crafting.platform"
-- [[
-- The Key is x,y,z concatenated
-- value is true if allowed
--]]
local allowed = {} -- key -> true

local function key(x,y,z) return x.."|"..y.."|"..z end
function allowed.allow(x,y,z) allowed[key(x,y,z)] = true end
function allowed.isAllowed(x,y,z) return allowed[key(x,y,z)] == true end

-- [[
-- Save the allowed table to disk
-- ]]
function allowed.Save(path)
   local data = ""
   for k,v in pairs(allowed) do
      if v == true then
         data = data .. k .. "\n"
      end
   end
   platform.saveFile(path, data)
end

-- [[
-- Load the allowed table from disk
-- ]]
function allowed.Load(path)
   local data = platform.readFile(path)
   if not data then return false end
   for line in data:gmatch("[^\n]+") do
      local x,y,z = line:match("([^|]+)|([^|]+)|([^|]+)")
      if x and y and z then
         allowed.allow(x,y,z)
      end
   end
   return true
end

return allowed