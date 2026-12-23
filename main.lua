require("drawings")
require("helpers")
require("footsteps")
require("console.devmenu")

local particles = require("particles")
local ui = require("lovr-ui2d.ui2d.ui2d")
local notice = require("notice")
local cmds = require("console.commands")
local console = require("console.console")
local collision = require("collision")

local concrete, bgnoise, hudFont
currentMap = 1

-- map loader
function loadmap(map)
    local names = { "start", "parkour", "dev" }
    local name = names[map]

    if not name then
        notice.show("map not found")
        return
    end

    setmap(name, concrete)
    currentMap = map
    player.yaw, player.pitch = 0, 0
end

function testfunc()
    notice.show("is looping -> " .. tostring(bgnoise:isLooping()))
end

local function updatelighting()
    local t = game.camera.lighting.time
    local daylight = math.max(0, math.sin((t - 6) / 12 * math.pi))
    local r, g, b = 0.015 + daylight * 0.35, 0.02 + daylight * 0.55, 0.06 + daylight * 0.75

    game.camera.lighting.daylight = daylight
    game.camera.lighting.color = { r, g, b }
    lovr.graphics.setBackgroundColor(r, g, b)
end

function loadcommands()
    cmds:add("print", print)

    cmds:add("out", function(txt)
        notice.show(txt)
        console.open = false
    end)

    cmds:add("fov", function(fov)
        fov = tonumber(fov)
        if not fov or fov <= 0 or fov > 170 then
            notice.show("invalid fov (1-170)")
            console.open = false
            return
        end

        game.camera.fov = fov
        console.open = false
    end)

    cmds:add("getname", function()
        notice.show(game.plr.name)
        console.open = false
    end)

    cmds:add("showfps", function(state)
        game.dev.fps = state == "true"
        console.open = false
    end)

    cmds:add("bgvol", function(vol)
        vol = tonumber(vol)
        if not vol or vol < 0 or vol > 1 then
            notice.show("usage: bgvol <0-1>")
            return
        end

        sound_settings.bgvol = vol
        bgnoise:setVolume(vol)
        console.open = false
    end)

    cmds:add("test", testfunc)

    cmds:add("map", function(map)
        local id = tonumber(map)
        loadmap(id)

        if id and id >= 1 and id <= 3 then
            notice.show("map loaded: " .. id)
        end

        console.open = false
    end)

    cmds:add("time", function(value)
        value = tonumber(value)
        if not value or value < 0 or value > 24 then
            notice.show("usage: time <0-24>")
            console.open = false
            return
        end

        game.camera.lighting.time = value
        updatelighting()
        notice.show("time set to " .. value)
        console.open = false
    end)
end

function lovr.load()
    loadcommands()
    loadfootsteps()

    -- skybox
    sky = lovr.graphics.newTexture("/assets/sky.hdr")

    -- imgui
    ui.Init("lovr", 16)
    ui.SetColorTheme("dark")
    lovr.system.setMouseMode(devmenu.open and "normal" or "relative")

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
    objects = {{
        x = 0, y = 1, z = -3,
        sx = 2, sy = 2, sz = 2,
        texture = concrete,
        r = 1, g = 1, b = 1
    }}

    updatelighting()
    loadmap(1)
end

function lovr.update(dt)
    notice.update(dt)
	console.update(dt)
    
	-- imgui input
    ui.InputInfo()

    -- movement input
    local forward, sideways = 0, 0
    if lovr.system.isKeyDown("w") then forward = forward + 1 end
    if lovr.system.isKeyDown("s") then forward = forward - 1 end
    if lovr.system.isKeyDown("d") then sideways = sideways + 1 end
    if lovr.system.isKeyDown("a") then sideways = sideways - 1 end

    if console.open or devmenu.open then
        playfootsteps(console, devmenu, dt, forward, sideways, lovr.system.isKeyDown("lshift"))
        return
    end

    dt = math.min(dt, 0.05)

    -- speed
    local speed = player.speed
    if lovr.system.isKeyDown("lshift") then speed = speed * 1.7 end

    -- normalize movement
    local length = math.sqrt(forward * forward + sideways * sideways)
    if length > 0 then
        forward, sideways = forward / length, sideways / length
    end

    -- movement direction
    local dx = (-math.sin(player.yaw) * forward + math.cos(player.yaw) * sideways) * speed * dt
    local dz = (-math.cos(player.yaw) * forward - math.sin(player.yaw) * sideways) * speed * dt

    -- jump
    if lovr.system.isKeyDown("space") and player.grounded then
        player.velocityy = 7
        player.grounded = false
        particles.jump(player.x, player.y, player.z)
    end

    -- gravity
    player.velocityy = player.velocityy - 18 * dt
    local dy = player.velocityy * dt

    -- footsteps
    playfootsteps(console, devmenu, dt, forward, sideways, lovr.system.isKeyDown("lshift"))

    -- collision
    local wasGrounded = player.grounded
    collision.move(player, objects, dx, dy, dz)

    -- landing effect
    if not wasGrounded and player.grounded then
        particles.land(player.x, player.y, player.z)
    end

    particles.update(dt, player)
end

function lovr.mousemoved(x, y, dx, dy)
    if console.open or devmenu.open then return end

    player.yaw = player.yaw - dx * 0.003
    player.pitch = math.max(-1.5, math.min(1.5, player.pitch - dy * 0.003))
end

function lovr.keypressed(key, scancode, repeating)
    ui.KeyPressed(key, repeating)

    if key == "f1" then
        devmenu.open = not devmenu.open
        lovr.system.setMouseMode(devmenu.open and "normal" or "relative")
        return
    end

    if key == "escape" then lovr.event.quit() end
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

    -- skybox
    pass:setShader()
    local color = game.camera.lighting.color
    pass:setColor(0.15 + color[1] * 2, 0.15 + color[2] * 2, 0.15 + color[3] * 2)
    pass:skybox(sky)
    pass:setColor(1, 1, 1)
    pass:setProjection("perspective", math.rad(game.camera.fov))

    -- map
    for _, o in pairs(objects) do
        pass:setMaterial(o.texture)
        pass:setColor(o.r, o.g, o.b)
        pass:box(o.x, o.y, o.z, o.sx, o.sy, o.sz)
    end

    particles.draw(pass)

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
        drawdevmenu(ui, notice, bgnoise, concrete)
    end

    -- render imgui
    local ui_passes = ui.RenderFrame(pass)
    table.insert(ui_passes, pass)
    return lovr.graphics.submit(ui_passes)
end
