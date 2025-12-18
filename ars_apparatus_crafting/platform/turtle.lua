local M = {}

function M.readFile(path)
    local h = fs.open(path, "r")
    if not h then return nil, "Could not open file: " .. path end
    local s = h.readAll()
    h.close()
    return s
end

return M