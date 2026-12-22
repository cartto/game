local notice = require("notice")
require("globals")

local cmds = {}

local commands = {}

function cmds:add(name, cmd)
    commands[name] = cmd
end

function cmds:run(name, ...)
    if commands[name] then
        commands[name](...)
    end
end

return cmds, commands