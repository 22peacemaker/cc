local M = {}

function M.readFile(path)
    local file = io.open(path, "r")
    if not file then
        return nil, "Could not open file: " .. path
    end
    local content = file:read("*a")
    file:close()
    return content
end

function M.saveFile(path, content)
    local file = io.open(path, "w")
    if not file then
        return false, "Could not open file: " .. path
    end
    file:write(content)
    file:close()
    return true
end

return M