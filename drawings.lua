
local function part(x, y, z, sx, sy, sz, r, g, b, c)
    box(x, y, z, sx, sy, sz, r, g, b, c)
end

local function kill(x, z, sx, sz, c)
    part(x, 0.1, z, sx, 0.2, sz, 1, 0.02, 0.03, c)
    objects[#objects].kill = true
end

local function platform(x, z, w, d, h, c)
    part(x, h - 0.5, z, w, 1, d, 1, 1, 1, c)
end

local function scenery(x, y, z, sx, sy, sz, r, g, b, c)
    part(x, y, z, sx, sy, sz, r, g, b, c)
end

function startmap(c)
    objects = {}
    platform(0, 0, 14, 16, 0, c)

    -- surrounding industrial structures
    for z = -30, 20, 10 do
        scenery(-12, 7, z, 2, 14, 2, 0.35, 0.38, 0.42, c)
        scenery(12, 7, z, 2, 14, 2, 0.35, 0.38, 0.42, c)
    end

    -- starting decorations
    scenery(0, 5, -9, 14, 0.4, 0.4, 0.8, 0.25, 0.12, c)
    scenery(-5, 1, -4, 2, 2, 2, 0.3, 0.35, 0.4, c)
    scenery(5, 1, -4, 2, 2, 2, 0.3, 0.35, 0.4, c)
end

function devmap(c)
    objects = {}
    platform(0, 0, 12, 12, 0, c)

    part(0, 1.5, -6, 12, 3, 0.25, 1, 1, 1, c)
    part(0, 1.5, 6, 12, 3, 0.25, 1, 1, 1, c)
    part(-6, 1.5, 0, 0.25, 3, 12, 1, 1, 1, c)
    part(6, 1.5, 0, 0.25, 3, 12, 1, 1, 1, c)

    part(-2, 0.5, -2, 1, 1, 1, 0.8, 0.2, 0.2, c)
    part(2, 0.5, -2, 1, 1, 1, 0.2, 0.4, 0.9, c)
    part(0, 0.25, 3, 3, 0.5, 2, 0.2, 0.7, 0.3, c)
    part(0, 1, 3, 1, 1, 1, 0.9, 0.7, 0.2, c)
end

function easyparkour(c)
    objects = {}

    -- start
    platform(0, 0, 9, 14, 0, c)

    local course = {
        {0, -11, 4, 5, 0},
        {3, -19, 3, 4, 0.4},
        {6, -27, 4, 4, 0.8},
        {3, -35, 3, 4, 0.3},
        {-1, -43, 3, 5, 0},
        {-5, -52, 4, 4, 0.5},
        {-7, -61, 3, 4, 1},
        {-3, -70, 3, 4, 0.4},
        {2, -79, 4, 5, 0},
        {6, -88, 3, 4, 0.7},
        {8, -97, 3, 4, 1.1},
        {4, -106, 4, 4, 0.5},
        {0, -115, 3, 4, 0},
        {-4, -124, 3, 4, 0.5},
        {-7, -133, 4, 5, 1},
        {-4, -142, 3, 4, 0.4},
        {0, -151, 3, 4, 0},
        {5, -160, 4, 4, 0.6},
        {8, -169, 3, 4, 1},
        {5, -178, 3, 4, 0.5},
        {0, -187, 4, 5, 0},
        {-5, -196, 3, 4, 0.6},
        {-8, -205, 3, 4, 1},
        {-4, -214, 4, 4, 0.4},
        {1, -223, 3, 4, 0},
        {5, -232, 3, 4, 0.6},
        {0, -241, 5, 5, 0}
    }

    -- platforms
    for _, p in ipairs(course) do
        platform(p[1], p[2], p[3], p[4], p[5], c)
    end

    -- finish
    platform(0, -251, 12, 12, 0, c)

    -- industrial pillars along the route
    for z = -20, -240, -20 do
        scenery(-15, 5, z, 2, 12, 2, 0.35, 0.38, 0.42, c)
        scenery(15, 5, z, 2, 12, 2, 0.35, 0.38, 0.42, c)
        scenery(-15, 12, z, 2, 1, 2, 0.8, 0.22, 0.08, c)
        scenery(15, 12, z, 2, 1, 2, 0.8, 0.22, 0.08, c)
    end

    -- distant cross beams
    for z = -40, -240, -40 do
        scenery(0, 13, z, 30, 1, 1, 0.25, 0.28, 0.32, c)
    end

    -- finish gate
    scenery(-5, 3, -251, 0.6, 6, 1, 0.8, 0.15, 0.08, c)
    scenery(5, 3, -251, 0.6, 6, 1, 0.8, 0.15, 0.08, c)
    scenery(0, 6, -251, 10, 0.6, 1, 0.8, 0.15, 0.08, c)
end

-- compatibility with older main.lua
function parkourmap(c)
    easyparkour(c)
end

function setmap(name, c)
    objects = {}
    mapspawn = { x = 0, y = 0, z = 4 }

    player.x, player.y, player.z = 0, 0, 4
    player.velocityy = 0
    player.grounded = true

    local maps = {
        start = startmap,
        parkour = easyparkour,
        dev = devmap
    }

    if maps[name] then maps[name](c) end
    currentmap = name
end