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


function parkourmap(concrete)

    -- COLORS
    local white = {0.75, 0.78, 0.82}
    local blue = {0.12, 0.35, 0.85}
    local red = {0.85, 0.12, 0.10}
    local dark = {0.16, 0.17, 0.20}
    local yellow = {0.95, 0.68, 0.08}

    -- STARTING PLATFORM
    box(0, -0.25, 3, 12, 0.5, 12, 0.25, 0.27, 0.30, concrete)

    -- STARTING SIDE WALLS
    box(-6, 1, 0, 0.4, 2, 10, 0.3, 0.32, 0.36, concrete)
    box(6, 1, 0, 0.4, 2, 10, 0.3, 0.32, 0.36, concrete)

    -- SECTION 1: LEFT BANK
    box(-5, 0.5, -7, 10, 1, 12, blue[1], blue[2], blue[3], concrete)

    -- SECTION 2: RIGHT BANK
    box(5, 1, -17, 10, 1, 12, red[1], red[2], red[3], concrete)

    -- SECTION 3: HIGH SPEED STRAIGHT
    box(0, 1.5, -29, 9, 1, 14, dark[1], dark[2], dark[3], concrete)

    -- SECTION 4: LEFT TRANSITION
    box(-6, 2, -42, 10, 1, 14, blue[1], blue[2], blue[3], concrete)

    -- SECTION 5: RIGHT TRANSITION
    box(6, 2.5, -55, 10, 1, 14, red[1], red[2], red[3], concrete)

    -- SECTION 6: LONG JUMP
    box(0, 3, -69, 8, 1, 12, dark[1], dark[2], dark[3], concrete)

    -- SECTION 7: LEFT BANK
    box(-6, 3.5, -82, 10, 1, 14, blue[1], blue[2], blue[3], concrete)

    -- SECTION 8: RIGHT BANK
    box(6, 4, -96, 10, 1, 14, red[1], red[2], red[3], concrete)

    -- FINAL STRAIGHT
    box(0, 4, -110, 12, 1, 14, dark[1], dark[2], dark[3], concrete)

    -- FINISH PLATFORM
    box(0, 4.5, -125, 16, 1, 16, yellow[1], yellow[2], yellow[3], concrete)

    -- FINISH MARKER
    box(0, 6, -125, 0.5, 3, 0.5, 1, 0.85, 0.1, concrete)

    -- DECORATIVE SIDE PILLARS
    box(-9, 3, -29, 0.6, 6, 0.6, blue[1], blue[2], blue[3], concrete)
    box(9, 3, -29, 0.6, 6, 0.6, red[1], red[2], red[3], concrete)

    box(-9, 4, -69, 0.6, 8, 0.6, blue[1], blue[2], blue[3], concrete)
    box(9, 4, -69, 0.6, 8, 0.6, red[1], red[2], red[3], concrete)

    box(-9, 5, -110, 0.6, 10, 0.6, blue[1], blue[2], blue[3], concrete)
    box(9, 5, -110, 0.6, 10, 0.6, red[1], red[2], red[3], concrete)

    -- DECORATIVE CHECKPOINT MARKERS
    box(0, 2, -29, 3, 0.2, 0.3, yellow[1], yellow[2], yellow[3], concrete)
    box(0, 3, -69, 3, 0.2, 0.3, yellow[1], yellow[2], yellow[3], concrete)
    box(0, 4, -110, 3, 0.2, 0.3, yellow[1], yellow[2], yellow[3], concrete)

end
