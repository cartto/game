require("drawings")
require("helpers")
require("console.devmenu")

local ui = require("lovr-ui2d.ui2d.ui2d")

local notice = require("notice")
local cmds = require("console.commands")
local console = require("console.console")
local collision = require("collision")

local concrete
local bgnoise
local hudFont

function testfunc()
    notice.show("is looping -> " .. tostring(bgnoise:isLooping()))
end

function loadcommands()
    cmds:add(
        "print",
        function(txt)
            print(txt)
        end
    )

    cmds:add(
        "out",
        function(txt)
            notice.show(txt)
            console.open = false
        end
    )

    cmds:add(
        "fov",
        function(fov)
            fov = tonumber(fov)

            if not fov or fov > 170 or fov <= 0 then
                notice.show("invalid fov (1-170)")
                console.open = false
                return
            end

            game.camera.fov = fov
            console.open = false
        end
    )

    cmds:add(
        "getname",
        function()
            notice.show(game.plr.name)
            console.open = false
        end
    )

    cmds:add(
        "showfps",
        function(state)
            game.dev.fps = state == "true"
            console.open = false
        end
    )

    cmds:add(
        "bgvol",
        function(vol)
            vol = tonumber(vol)

            if not vol or vol < 0 or vol > 1 then
                notice.show("usage: bgvol <0-1>")
                return
            end

            sound_settings.bgvol = vol
            bgnoise:setVolume(vol)
            console.open = false
        end
    )

    cmds:add(
        "test",
        function()
            testfunc()
        end
    )
end

function lovr.load()
    loadcommands()

    -- imgui
    ui.Init("lovr", 16)
    ui.SetColorTheme("dark")

    if devmenu.open then
        lovr.system.setMouseMode("normal")
    else
        lovr.system.setMouseMode("relative")
    end

    -- audio
    bgnoise = lovr.audio.newSource("/assets/bgnoise.wav")
    bgnoise:setVolume(sound_settings.bgvol)
    bgnoise:setLooping(true)
    bgnoise:play()

    -- hud
    hudFont = lovr.graphics.newFont(24)
    hudFont:setPixelDensity(1)

    -- map
    concrete = lovr.graphics.newTexture("/assets/concrete.png")

    objects = {
        {
            x = 0,
            y = 1,
            z = -3,
            sx = 2,
            sy = 2,
            sz = 2,
            texture = concrete,
            r = 1,
            g = 1,
            b = 1
        }
    }

    lovr.graphics.setBackgroundColor(0.12, 0.12, 0.14)

    devmap(concrete)
end

function lovr.update(dt)
    notice.update(dt)

    -- imgui input
    ui.InputInfo()

    if console.open or devmenu.open then
        return
    end

    dt = math.min(dt, 0.05)

    -- movement input
    local forward = 0
    local sideways = 0

    if lovr.system.isKeyDown("w") then
        forward = forward + 1
    end
    if lovr.system.isKeyDown("s") then
        forward = forward - 1
    end
    if lovr.system.isKeyDown("d") then
        sideways = sideways + 1
    end
    if lovr.system.isKeyDown("a") then
        sideways = sideways - 1
    end

    -- speed
    local speed = player.speed

    if lovr.system.isKeyDown("lshift") then
        speed = speed * 1.7
    end

    -- normalize movement
    local length = math.sqrt(forward * forward + sideways * sideways)

    if length > 0 then
        forward = forward / length
        sideways = sideways / length
    end

    -- movement direction
    local dx = (-math.sin(player.yaw) * forward + math.cos(player.yaw) * sideways) * speed * dt

    local dz = (-math.cos(player.yaw) * forward - math.sin(player.yaw) * sideways) * speed * dt

    -- jump
    if lovr.system.isKeyDown("space") and player.grounded then
        player.velocityy = 7
        player.grounded = false
    end

    -- gravity
    player.velocityy = player.velocityy - 18 * dt

    local dy = player.velocityy * dt

    -- collision
    collision.move(player, objects, dx, dy, dz)

    -- arena boundaries
    player.x = math.max(-5.3, math.min(5.3, player.x))
    player.z = math.max(-5.3, math.min(5.3, player.z))
end

function lovr.mousemoved(x, y, dx, dy)
    if console.open or devmenu.open then
        return
    end

    player.yaw = player.yaw - dx * 0.003
    player.pitch = math.max(-1.5, math.min(1.5, player.pitch - dy * 0.003))
end

function lovr.keypressed(key, scancode, repeating)
    ui.KeyPressed(key, repeating)

    if key == "f1" then
        devmenu.open = not devmenu.open
            lovr.system.setMouseMode(devmenu.open and "normal" or "relative")
        if devmenu.open then
            lovr.system.setMouseMode("normal")
        else
            lovr.system.setMouseMode("relative")
        end

        return
    end

    if key == "escape" then
        lovr.event.quit()
    end

    console.keypressed(key)
end

function lovr.keyreleased(key)
    ui.KeyReleased()
end

function lovr.wheelmoved(dx, dy)
    ui.WheelMoved(dx, dy)
end

function lovr.textinput(text)
    ui.TextInput(text)
    console.textinput(text)
end

function lovr.draw(pass)
    -- camera
    local camera = lovr.math.newMat4()

    camera:translate(player.x, player.y + 1.7, player.z)
    camera:rotate(player.yaw, 0, 1, 0)
    camera:rotate(player.pitch, 1, 0, 0)

    pass:setViewPose(1, camera)
    pass:setProjection("perspective", math.rad(game.camera.fov))

    -- map
    for _, o in pairs(objects) do
        pass:setMaterial(o.texture)
        pass:setColor(o.r, o.g, o.b)
        pass:box(o.x, o.y, o.z, o.sx, o.sy, o.sz)
    end

    -- reset material
    pass:setMaterial()
    pass:setColor(1, 1, 1)

    -- existing ui
    console.draw(pass, camera, math.rad(game.camera.fov))
    notice.draw(pass, camera, math.rad(game.camera.fov))

    -- fps
    if game.dev.fps then
        pass:origin()
        pass:setViewPose(1, lovr.math.newMat4())
        pass:setProjection("orthographic")

        pass:setDepthTest()
        pass:setShader()
        pass:setMaterial()
        pass:setFont(hudFont)
        pass:setColor(1, 1, 1, 1)

        pass:text("FPS: " .. lovr.timer.getFPS(), 90, 12, 0, 1)
    end

    if devmenu.open then
        pass:setProjection(1, lovr.math.newMat4():orthographic(pass:getDimensions()))
        drawdevmenu(ui, notice)
    end

    -- render imgui
    local ui_passes = ui.RenderFrame(pass)

    table.insert(ui_passes, pass)

    return lovr.graphics.submit(ui_passes)
end