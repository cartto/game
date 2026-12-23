local cmd = require("console.commands")

local console = {
    open = false,
    InputText = "",
    history = {},
    maxhistory = 8,
    historyIndex = 0,
    ignoreK = false,
    blink = 0
}

function console.toggle()
    console.open = not console.open
end

function console.keypressed(key)
    if key == "=" then
        console.ignoreK = true
        console.toggle()
        return
    end

    if not console.open then return end

    if key == "escape" then
        console.open = false

    elseif key == "return" then
        local input = console.InputText

        if input ~= "" then
            console.history[#console.history + 1] = input

            local args = string.split(input, " ")
            local name = table.remove(args, 1)

            cmd:run(name, table.unpack(args))

            console.InputText = ""
            console.historyIndex = 0
        end

    elseif key == "backspace" then
        console.InputText =
            console.InputText:sub(1, -2)

    elseif key == "up" then
        if #console.history > 0 then
            console.historyIndex = math.min(
                console.historyIndex + 1,
                #console.history
            )

            console.InputText =
                console.history[
                    #console.history - console.historyIndex + 1
                ]
        end

    elseif key == "down" then
        if console.historyIndex > 1 then
            console.historyIndex = console.historyIndex - 1

            console.InputText =
                console.history[
                    #console.history - console.historyIndex + 1
                ]
        else
            console.historyIndex = 0
            console.InputText = ""
        end
    end
end

function console.textinput(text)
    if text == "=" and console.ignoreK then
        console.ignoreK = false
        return
    end

    if console.open then
        console.InputText = console.InputText .. text
        console.historyIndex = 0
    end
end

function console.update(dt)
    console.blink = console.blink + dt
end

function console.draw(pass, camera, fov)
    if not console.open then return end

    pass:setViewPose(1, lovr.math.newMat4())
    pass:setProjection("orthographic")
    pass:setDepthTest()
    pass:setDepthWrite(false)
    pass:setCullMode("none")
    pass:setMaterial()
    pass:setShader()

    local function print(text, x, y, size, r, g, b)
        pass:setColor(r, g, b, 1)
        pass:text(
            text, x, y, 0,
            size, 0, 0, 0, 1, 0, "left"
        )
    end

    -- Main title
    print("// SYSTEM", 20, 12, 18,
        0.58, 0.30, 0.33)

    print("CONSOLE", 18, 35, 48,
        1.0, 0.08, 0.14)

    print("DEVELOPER TERMINAL", 22, 88, 18,
        0.72, 0.32, 0.35)

    print("SOURCE INTERFACE", 22, 114, 16,
        0.45, 0.47, 0.51)

    print("================================================",
        18, 143, 14,
        0.65, 0.09, 0.13)

    -- Session information
    print("SESSION", 18, 170, 19,
        0.95, 0.37, 0.29)

    print("ACTIVE", 125, 170, 19,
        0.38, 0.85, 0.48)

    print("COMMANDS", 18, 205, 17,
        0.55, 0.57, 0.61)

    print(tostring(#console.history) .. " EXECUTED",
        140, 205, 17,
        0.70, 0.70, 0.73)

    -- History separator
    print("------------------------------------------------",
        18, 238, 14,
        0.34, 0.35, 0.38)

    -- Command history
    local count = math.min(
        #console.history,
        console.maxhistory
    )

    if count == 0 then
        print("NO COMMANDS ENTERED", 18, 275, 19,
            0.52, 0.53, 0.56)

        print("Waiting for input...", 18, 311, 18,
            0.39, 0.41, 0.44)
    end

    for i = 1, count do
        local index = #console.history - count + i
        local y = 270 + (i - 1) * 32

        print(">", 18, y, 23,
            0.95, 0.15, 0.19)

        print(console.history[index], 48, y, 21,
            0.82, 0.77, 0.72)
    end

    -- Input section
    print("INPUT", 18, 570, 19,
        0.95, 0.37, 0.29)

    print("COMMAND LINE", 120, 570, 17,
        0.50, 0.52, 0.55)

    print("------------------------------------------------",
        18, 603, 14,
        0.34, 0.35, 0.38)

    -- Input prompt
    print("]", 18, 638, 30,
        0.95, 0.12, 0.16)

    local cursor = ""

    if math.floor(console.blink * 2) % 2 == 0 then
        cursor = "_"
    end

    print(console.InputText .. cursor,
        52, 638, 27,
        0.95, 0.79, 0.52)

    -- Keyboard hints
    print("ENTER", 18, 690, 16,
        0.95, 0.30, 0.25)

    print("EXECUTE", 95, 690, 16,
        0.55, 0.57, 0.60)

    print("UP / DOWN", 220, 690, 16,
        0.95, 0.30, 0.25)

    print("HISTORY", 370, 690, 16,
        0.55, 0.57, 0.60)

    print("ESC", 510, 690, 16,
        0.95, 0.30, 0.25)

    print("CLOSE", 565, 690, 16,
        0.55, 0.57, 0.60)

    -- Footer branding
    print("DEVELOPER CONSOLE",
        18, 735, 15,
        0.40, 0.42, 0.45)

    print("BUILD 01",
        500, 735, 15,
        0.40, 0.42, 0.45)

    -- Restore rendering
    pass:setDepthWrite(true)
    pass:setCullMode("back")
    pass:setViewPose(1, camera)
    pass:setProjection("perspective", fov)
end

return console