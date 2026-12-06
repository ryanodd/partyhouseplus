if (!instance_exists(o09__Game))
    exit;

if (instance_number(o09_eFishman) >= 6)
{
    if (o09__Game.state == o09__Game.GAMESTATE_PLAY)
        alarm[1] = 300;
    
    exit;
}

with (o09__Game)
    scrSfx(soundFishmanEmerge, 70, false, false);

for (var i = 0; i < 3; i++)
{
    obj = instance_create(2752 - (48 * i), y + 16, o09_eFishman);
    
    with (obj)
    {
        state = 299;
        speed = 2;
        ignoreCollisionUntilLanded = true;
        instance_create(x, y, o09_fxSplash);
    }
}

if (o09__Game.state == o09__Game.GAMESTATE_PLAY)
    alarm[1] = 600;
