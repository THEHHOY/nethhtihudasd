local function sleep(time)
    local t = chip.getTime()
    while true do
        coroutine.yield()
        if t + (time * 1000) <= chip.getTime() then
            break
        end
    end
end

_G.fs = peripherals.locate("file system")

function _G.dofile(file, ...)
    local handle = fs.open(file)
    local data = handle.read("a")
    handle.close()
    local func, err = load(data,"="..file)
    if not func then return false, err end
    local success, err = pcall(func, ...)
    if not success then return false, err end
    return true
end

NexB.setCursorPos(1,1)
NexB.writeScr("Launching Shell")
local success, err = dofile("system:hos/bin/shell.lua")
if not success then error(err) end