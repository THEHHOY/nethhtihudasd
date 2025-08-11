local dir = "system:"
_G.shell = {}
_G.shell.getWorkingDirectory = function()
    return dir
end
_G.shell.setWorkingDirectory = function(dirs)
    dir = dirs
    return true
end

while true do
    NexB.writeScr(dir.." $ ")
    local ans = NexB.getInput()
    local program, argsStr = ans:match("^(%S+)%s*(.*)$")
    local args = {}
    for arg in argsStr:gmatch("%S+") do
        table.insert(args, tonumber(arg) or arg)
    end
    if fs.exists(dir..program..".lua") then
        dofile(dir.."/"..program..".lua",table.unpack(args))
    elseif fs.exists("system:hos/bin/"..program..".lua") then
        dofile("system:hos/bin/"..program..".lua",table.unpack(args))
    else
        screen.setColor(255,1,1)
        NexB.writeScr("\nProgram "..dir..program.." not found. Type help to get available programs!\n")
    end
end