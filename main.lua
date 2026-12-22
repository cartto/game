require("drawings")
require("helpers")
local notice = require("notice")

local cmds = require("console.commands")
local console = require("console.console")

local concrete = nil

local hudFont

function loadcommands()
    cmds:add("print", function(txt)
        print(txt)
    end)

    cmds:add("out", function(txt)
        notice.show(txt)
        console.open = false
    end)

    cmds:add("fov", function(fov)
       if tonumber(fov) > 170 then notice.show("fov cannot be over 170") console.open = false end
            game.camera.fov = tonumber(fov)
    end)

    cmds:add("getname", function()
        notice.show(game.plr.name)
        console.open = false
    end)

    cmds:add("showfps", function(state)
        if state == "true" then game.dev.fps = true 
        else game.dev.fps = fase 
            end
    end)
end

function lovr.load()
    loadcommands()
    
    hudFont = lovr.graphics.newFont(24)
    hudFont:setPixelDensity(1)
    
    objects = {}

    concrete = lovr.graphics.newTexture("/assets/concrete.png")
    lovr.graphics.setBackgroundColor(0.12, 0.12, 0.14)
    lovr.system.setMouseMode("relative")

    devmap(concrete)
end

function lovr.update(dt)
    notice.update(dt)
    
    if console.open then return game.test end
    
    dt = math.min(dt, 0.05)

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

    local speed = player.speed

    if lovr.system.isKeyDown("lshift") then
        speed = speed * 1.7
    end

    local length = math.sqrt(forward * forward + sideways * sideways)

    if length > 0 then
        forward = forward / length
        sideways = sideways / length

        local dx = -math.sin(player.yaw) * forward + math.cos(player.yaw) * sideways
        local dz = -math.cos(player.yaw) * forward - math.sin(player.yaw) * sideways

        player.x = player.x + dx * speed * dt
        player.z = player.z + dz * speed * dt
    end

    -- arena boundaries
    player.x = math.max(-5.3, math.min(5.3, player.x))
    player.z = math.max(-5.3, math.min(5.3, player.z))

    -- jump
    if lovr.system.isKeyDown("space") and player.grounded then
        player.velocityy = 7
        player.grounded = false
    end

    player.velocityy = player.velocityy - 18 * dt
    player.y = player.y + player.velocityy * dt

    if player.y <= 0 then
        player.y = 0
        player.velocityy = 0
        player.grounded = true
    end
end

function lovr.mousemoved(x, y, dx, dy)
    if console.open then return end
    player.yaw = player.yaw - dx * 0.003
    player.pitch = math.max(-1.5, math.min(1.5, player.pitch - dy * 0.003))
end

function lovr.keypressed(key)
    if key == "escape" then
        lovr.event.quit()
    end
    console.keypressed(key)
    
end

function lovr.textinput(text)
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

    -- reset material before drawing hands
    pass:setMaterial()
    pass:setColor(1, 1, 1)

    drawhands(pass)
    console.draw(pass, camera, math.rad(game.camera.fov))
    notice.draw(pass, camera, math.rad(game.camera.fov))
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
end
