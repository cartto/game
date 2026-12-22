
local collision = {}

local half = 0.3
local height = 1.7

function collision.move(player, objects, dx, dy, dz)
    -- Horizontal X
    local nextX = player.x + dx

    for _, o in pairs(objects) do
        if type(o) == "table" and o.sx then
            local minX = o.x - o.sx / 2
            local maxX = o.x + o.sx / 2
            local minY = o.y - o.sy / 2
            local maxY = o.y + o.sy / 2
            local minZ = o.z - o.sz / 2
            local maxZ = o.z + o.sz / 2

            if player.y < maxY and player.y + height > minY
                and player.z + half > minZ and player.z - half < maxZ then

                if dx > 0 and player.x + half <= minX then
                    nextX = math.min(nextX, minX - half)
                elseif dx < 0 and player.x - half >= maxX then
                    nextX = math.max(nextX, maxX + half)
                end
            end
        end
    end

    player.x = nextX

    -- Horizontal Z
    local nextZ = player.z + dz

    for _, o in pairs(objects) do
        if type(o) == "table" and o.sx then
            local minX = o.x - o.sx / 2
            local maxX = o.x + o.sx / 2
            local minY = o.y - o.sy / 2
            local maxY = o.y + o.sy / 2
            local minZ = o.z - o.sz / 2
            local maxZ = o.z + o.sz / 2

            if player.y < maxY and player.y + height > minY
                and player.x + half > minX and player.x - half < maxX then

                if dz > 0 and player.z + half <= minZ then
                    nextZ = math.min(nextZ, minZ - half)
                elseif dz < 0 and player.z - half >= maxZ then
                    nextZ = math.max(nextZ, maxZ + half)
                end
            end
        end
    end

    player.z = nextZ

    -- Vertical movement
    local oldY = player.y
    local nextY = player.y + dy

    player.grounded = false

    for _, o in pairs(objects) do
        if type(o) == "table" and o.sx then
            local minX = o.x - o.sx / 2
            local maxX = o.x + o.sx / 2
            local minZ = o.z - o.sz / 2
            local maxZ = o.z + o.sz / 2

            if player.x + half > minX and player.x - half < maxX
                and player.z + half > minZ and player.z - half < maxZ then

                local top = o.y + o.sy / 2
                local bottom = o.y - o.sy / 2

                if dy <= 0 and oldY >= top and nextY <= top then
                    nextY = top
                    player.velocityy = 0
                    player.grounded = true

                elseif dy > 0 and oldY + height <= bottom
                    and nextY + height >= bottom then
                    nextY = bottom - height
                    player.velocityy = 0
                end
            end
        end
    end

    player.y = math.max(0, nextY)

    if player.y == 0 then
        player.velocityy = 0
        player.grounded = true
    end
end

return collision