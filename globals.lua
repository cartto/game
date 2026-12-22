player = {
    width = 0.6,
    height = 1.7,
    x = 0,
    y = 0,
    z = 4,
    yaw = 0,
    pitch = 0,
    speed = 5,
    velocityy = 0,
    grounded = true,
    name = "player"
}

sound_settings = {
    bgvol = 0.7 -- 0.7
}

game = {    
    plr = player,
    sounds = sound_settings,
    dev = {
        fps = true,
    },
    camera = {
        ["fov"] = 60
    };
}

