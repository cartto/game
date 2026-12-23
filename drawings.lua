
local function part(x,y,z,sx,sy,sz,r,g,b,c)
    box(x,y,z,sx,sy,sz,r,g,b,c)
end

local function kill(x,z,sx,sz,c)
    part(x,0.1,z,sx,0.2,sz,1,0.02,0.03,c)
    objects[#objects].kill = true
end

function devmap(c)
    -- original starting room
    part(0,-0.25,0,12,0.5,12,1,1,1,c)
    part(0,1.5,-6,12,3,0.25,1,1,1,c)
    part(0,1.5,6,12,3,0.25,1,1,1,c)
    part(-6,1.5,0,0.25,3,12,1,1,1,c)
    part(6,1.5,0,0.25,3,12,1,1,1,c)
    part(-2,0.5,-2,1,1,1,0.8,0.2,0.2,c)
    part(2,0.5,-2,1,1,1,0.2,0.4,0.9,c)
    part(0,0.25,3,3,0.5,2,0.2,0.7,0.3,c)
    part(0,1,3,1,1,1,0.9,0.7,0.2,c)
end

function setmap(name,c)
    objects = {}
    mapspawn = {x=0,y=0,z=4}
    player.x,player.y,player.z = 0,0,4
    player.velocityy = 0
    player.grounded = true

    if name == "parkour" then
        parkourmap(c)
    else
        devmap(c)
    end
    currentmap = name
end
