
local particles = {}
local list = {}
local timer = 0

local function spawn(x,y,z,vx,vy,vz,size,life,r,g,b)
    list[#list+1] = {
        x=x,y=y,z=z,
        vx=vx,vy=vy,vz=vz,
        size=size,life=life,maxlife=life,
        r=r,g=g,b=b
    }
end

function particles.jump(x,y,z)
    for i=1,10 do
        local a=math.random()*math.pi*2
        local s=math.random()*2+0.5

        spawn(x,y+0.05,z,
            math.cos(a)*s,math.random()*2,
            math.sin(a)*s,
            0.035,0.45,
            0.65,0.65,0.65)
    end
end

function particles.land(x,y,z)
    for i=1,24 do
        local a=math.random()*math.pi*2
        local s=math.random()*3+1

        spawn(x,y+0.08,z,
            math.cos(a)*s,math.random()*1.8,
            math.sin(a)*s,
            math.random()*0.055+0.025,
            math.random()*0.35+0.3,
            0.72,0.68,0.59)
    end
end

function particles.update(dt,p)
    timer=timer+dt

    -- floating ambient dust
    if timer>0.12 then
        timer=0

        for i=1,2 do
            spawn(
                p.x+math.random(-12,12),
                p.y+math.random(1,8),
                p.z+math.random(-12,12),
                (math.random()-0.5)*0.3,
                math.random()*0.25,
                (math.random()-0.5)*0.3,
                0.018,math.random()*4+3,
                0.65,0.65,0.65
            )
        end
    end

    for i=#list,1,-1 do
        local v=list[i]
        v.life=v.life-dt

        if v.life<=0 then
            table.remove(list,i)
        else
            v.vy=v.vy-2*dt
            v.x=v.x+v.vx*dt
            v.y=v.y+v.vy*dt
            v.z=v.z+v.vz*dt

            v.vx=v.vx*0.98
            v.vz=v.vz*0.98
        end
    end
end

function particles.draw(pass)
    for _,v in ipairs(list) do
        local fade=v.life/v.maxlife
        local size=v.size*fade

        pass:setColor(v.r,v.g,v.b,fade)
        pass:sphere(v.x,v.y,v.z,size,5,4)
    end

    pass:setColor(1,1,1,1)
end

return particles
