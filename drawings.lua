function drawhands(pass)
    local cx = player.x
    local cy = player.y + 1.7
    local cz = player.z

    -- forearms
    viewbox(pass, cx, cy, cz, -0.38, -0.39, -0.55, 0.18, 0.18, 0.65, 0.65, 0.43, 0.30)
    viewbox(pass, cx, cy, cz, 0.38, -0.39, -0.55, 0.18, 0.18, 0.65, 0.65, 0.43, 0.30)

    -- palms
    viewbox(pass, cx, cy, cz, -0.38, -0.30, -0.92, 0.23, 0.17, 0.20, 0.72, 0.51, 0.38)
    viewbox(pass, cx, cy, cz, 0.38, -0.30, -0.92, 0.23, 0.17, 0.20, 0.72, 0.51, 0.38)

    -- fingers
    for i = 0, 3 do
        viewbox(pass, cx, cy, cz, -0.46 + i * 0.055, -0.38, -1.02, 0.045, 0.07, 0.15, 0.72, 0.51, 0.38)
        viewbox(pass, cx, cy, cz, 0.30 + i * 0.055, -0.38, -1.02, 0.045, 0.07, 0.15, 0.72, 0.51, 0.38)
    end

    -- thumbs
    viewbox(pass, cx, cy, cz, -0.53, -0.29, -0.96, 0.09, 0.09, 0.17, 0.72, 0.51, 0.38)
    viewbox(pass, cx, cy, cz, 0.53, -0.29, -0.96, 0.09, 0.09, 0.17, 0.72, 0.51, 0.38)
end


function devmap(concrete)
      -- floor
    box(0, -0.25, 0, 12, 0.5, 12, 1, 1, 1, concrete)

    -- walls
    box(0, 1.5, -6, 12, 3, 0.25, 1, 1, 1, concrete)
    box(0, 1.5, 6, 12, 3, 0.25, 1, 1, 1, concrete)
    box(-6, 1.5, 0, 0.25, 3, 12, 1, 1, 1, concrete)
    box(6, 1.5, 0, 0.25, 3, 12, 1, 1, 1, concrete)

    -- test cubes
    box(-2, 0.5, -2, 1, 1, 1, 0.8, 0.2, 0.2, concrete)
    box(2, 0.5, -2, 1, 1, 1, 0.2, 0.4, 0.9, concrete)

    -- platform
    box(0, 0.25, 3, 3, 0.5, 2, 0.2, 0.7, 0.3, concrete)
    box(0, 1, 3, 1, 1, 1, 0.9, 0.7, 0.2, concrete)
end