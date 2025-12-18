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

return M