
local collision = {}
local half,height = 0.3,1.7

local function hit(p,o)
    return p.x+half > o.x-o.sx/2
    and p.x-half < o.x+o.sx/2
    and p.y < o.y+o.sy/2
    and p.y+height > o.y-o.sy/2
    and p.z+half > o.z-o.sz/2
    and p.z-half < o.z+o.sz/2
end

function collision.move(p,objects,dx,dy,dz)
    for _,o in pairs(objects) do
        if o.sx and not o.kill then
            if p.y < o.y+o.sy/2
            and p.y+height > o.y-o.sy/2
            and p.z+half > o.z-o.sz/2
            and p.z-half < o.z+o.sz/2 then
                if dx > 0 and p.x+half <= o.x-o.sx/2 then
                    dx = math.min(dx,o.x-o.sx/2-half-p.x)
                elseif dx < 0 and p.x-half >= o.x+o.sx/2 then
                    dx = math.max(dx,o.x+o.sx/2+half-p.x)
                end
            end
        end
    end
    p.x = p.x+dx

    for _,o in pairs(objects) do
        if o.sx and not o.kill then
            if p.y < o.y+o.sy/2
            and p.y+height > o.y-o.sy/2
            and p.x+half > o.x-o.sx/2
            and p.x-half < o.x+o.sx/2 then
                if dz > 0 and p.z+half <= o.z-o.sz/2 then
                    dz = math.min(dz,o.z-o.sz/2-half-p.z)
                elseif dz < 0 and p.z-half >= o.z+o.sz/2 then
                    dz = math.max(dz,o.z+o.sz/2+half-p.z)
                end
            end
        end
    end
    p.z = p.z+dz

    local oldY = p.y
    local nextY = p.y+dy
    p.grounded = false

    for _,o in pairs(objects) do
        if o.sx and not o.kill
        and p.x+half > o.x-o.sx/2
        and p.x-half < o.x+o.sx/2
        and p.z+half > o.z-o.sz/2
        and p.z-half < o.z+o.sz/2 then
            local top = o.y+o.sy/2
            local bottom = o.y-o.sy/2

            if dy <= 0 and oldY >= top and nextY <= top then
                nextY = top
                p.velocityy = 0
                p.grounded = true
            elseif dy > 0 and oldY+height <= bottom
            and nextY+height >= bottom then
                nextY = bottom-height
                p.velocityy = 0
            end
        end
    end

   p.y = nextY

    -- fall death
    if p.y < -30 then
        local s = mapspawn or {x=0,y=0,z=4}
        p.x,p.y,p.z = s.x,s.y,s.z
        p.velocityy = 0
        p.grounded = true
        return
    end

    for _,o in pairs(objects) do
        if o.kill and hit(p,o) then
            local s = mapspawn or {x=0,y=0,z=4}
            p.x,p.y,p.z = s.x,s.y,s.z
            p.velocityy = 0
            p.grounded = true
            return
        end
    end
end

return collision
