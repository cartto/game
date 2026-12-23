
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


function easyparkour(concrete)
    objects = {}

    local function platform(x, z, w, d, h, color)
        table.insert(objects, {
            x = x, y = h - 0.5, z = z,
            sx = w, sy = 1, sz = d,
            texture = concrete,
            r = color or 1,
            g = color or 1,
            b = color or 1
        })
    end

    -- starting platform
    platform(0, 0, 9, 14, 0)

    -- long zigzag section
    local course = {
        {  0, -11, 4, 5, 0.0 },
        {  3, -19, 3, 4, 0.4 },
        {  6, -27, 4, 4, 0.8 },
        {  3, -35, 3, 4, 0.3 },
        { -1, -43, 3, 5, 0.0 },
        { -5, -52, 4, 4, 0.5 },
        { -7, -61, 3, 4, 1.0 },
        { -3, -70, 3, 4, 0.4 },
        {  2, -79, 4, 5, 0.0 },
        {  6, -88, 3, 4, 0.7 },
        {  8, -97, 3, 4, 1.1 },
        {  4, -106, 4, 4, 0.5 },
        {  0, -115, 3, 4, 0.0 },
        { -4, -124, 3, 4, 0.5 },
        { -7, -133, 4, 5, 1.0 },
        { -4, -142, 3, 4, 0.4 },
        {  0, -151, 3, 4, 0.0 },
        {  5, -160, 4, 4, 0.6 },
        {  8, -169, 3, 4, 1.0 },
        {  5, -178, 3, 4, 0.5 },
        {  0, -187, 4, 5, 0.0 },
        { -5, -196, 3, 4, 0.6 },
        { -8, -205, 3, 4, 1.0 },
        { -4, -214, 4, 4, 0.4 },
        {  1, -223, 3, 4, 0.0 },
        {  5, -232, 3, 4, 0.6 },
        {  0, -241, 5, 5, 0.0 }
    }

    for _, p in ipairs(course) do
        platform(p[1], p[2], p[3], p[4], p[5])
    end

    -- final platform
    platform(0, -251, 12, 12, 0)

    -- finish marker blocks
    platform(-3, -251, 0.5, 3, 2, 0.2)
    platform(3, -251, 0.5, 3, 2, 0.2)

end


function setmap(name,c)
    objects = {}
    mapspawn = {x=0,y=0,z=4}
    player.x,player.y,player.z = 0,0,4
    player.velocityy = 0
    player.grounded = true

    if name == "parkour" then
        easyparkour(c)
    elseif name == "dev" then
        devmap(c)
    end
    currentmap = name
end
