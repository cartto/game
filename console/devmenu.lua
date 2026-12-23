devmenu = {
    open = false
}

local sounds = false

function drawdevmenu(...)
    local ui, notice, bgnoise = ...
    ui.Begin("private menu", 30, 30)

    if ui.Button("test notification") then
        notice.show("tested!")
    end
    if ui.Button("bg noise") then
        sounds = not sounds
        if sounds then
            bgnoise:setVolume(0)
        else
            bgnoise:setVolume(0.7)
        end
    end

    game.camera.fov = ui.SliderInt("fov", game.camera.fov, 60, 170)

    ui.Separator()
    ui.Label("player")
    ui.SameLine()
    ui.Label("name: " .. tostring(game.plr.name))

    ui.End(pass)
end
