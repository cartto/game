
devmenu = {open = false}
local sounds = false

function drawdevmenu(ui,notice,bgnoise,concrete)
    ui.Begin("private menu",30,30)

    if ui.Button("test notification") then
        notice.show("tested!")
    end

    if ui.Button("bg noise") then
        sounds = not sounds
        bgnoise:setVolume(sounds and 0 or 0.7)
    end

    ui.Separator()
    ui.Label("maps")

    if ui.Button("starting room") then
        setmap("start",concrete)
    end

    if ui.Button("parkour") then
        setmap("parkour",concrete)
    end

    ui.Label("current: "..tostring(currentmap or "start"))
    ui.Separator()

    game.camera.fov = ui.SliderInt(
        "fov",game.camera.fov,60,170
    )

    ui.Separator()
    ui.Label("player")
    ui.SameLine()
    ui.Label("name: "..tostring(game.plr.name))

    ui.End(pass)
end
