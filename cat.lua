local args = {...}

local directory = shell.dir()
local full_path = fs.combine(directory, tostring(args[1]))


local file = fs.open(full_path, "r")

if file then
    local contents = file.readAll()
    print(contents)
    file.close()
elseif args[1] == nil then
    print("No valid file provided")
else
    print("File not found: " .. tostring(args[1]))
end
