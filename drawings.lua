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