local dir = shell.getWorkingDirectory()

local dt = fs.getChildren(dir)
NexB.writeScr("\n")
for i,a in ipairs(dt) do
    NexB.writeScr(a.."\n")
end