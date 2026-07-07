local M = {}

function M.readFile(path)
    local h = fs.open(path, "r")
    if not h then return nil, "Could not open file: " .. path end
    local s = h.readAll()
    h.close()
    return s
end

function M.saveFile(path, content)
    local h = fs.open(path, "w")
    if not h then return false, "Could not open file: " .. path end
    h.write(content)
    h.close()
    return true
end

return M