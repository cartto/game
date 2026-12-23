
local footsteps

function loadfootsteps(vol)
    footsteps = lovr.audio.newSource("/assets/footsteps.wav")
    footsteps:setVolume(vol or 0.6)
end

function playfootsteps(console, devmenu, dt, forward, sideways, running)
    local moving = forward ~= 0 or sideways ~= 0

    local shouldplay = moving
        and player.grounded
        and not console.open
        and not devmenu.open

    if shouldplay then
        footsteps:setPitch(running and 1.5 or 1)

        if not footsteps:isPlaying() then
            footsteps:play()
        end
    else
        if footsteps:isPlaying() then
            footsteps:stop()
        end
    end
end
