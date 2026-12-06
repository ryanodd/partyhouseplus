if (!instance_exists(o09__Game))
    exit;

var _xv = camera_get_view_x(view_get_camera(0));

if (o09__Game.state != 0)
{
    hspeed = 0;
    
    with (o09__Game)
    {
        autoScroll = false;
        alarm[2] = -1;
    }
}
else if (o09__Game.sector == 15 && !o09__Game.autoScroll)
{
    if (!soundTrig && sprite_index == s09_SpikeVehicle && x >= (_xv - 176))
    {
        muteBGM();
        
        with (o09__Game)
            scrSfx(soundSpikeRollerEnter, 70);
        
        soundTrig = true;
    }
    
    if (x > (_xv + 96))
    {
        with (o09_SpikeRoller)
        {
            x = round(x);
            hspeed = 0;
        }
        
        with (o09__Game)
        {
            bgmTrig = false;
            autoScroll = true;
            alarm[2] = 2;
            areaWidth = screenWidth * 4;
        }
    }
}
else if (o09__Game.autoScroll)
{
    if (x > (o09__Game.areaX + (o09__Game.screenWidth * 3)))
    {
        with (o09_SpikeRoller)
        {
            x = round(x);
            hspeed = 0;
        }
        
        with (o09__Game)
        {
            muteBGM();
            bgmTrig = false;
            bgmDelay = 60;
            scrSfx(soundSpikeRollerStop, 80);
            autoScroll = false;
            alarm[2] = -1;
            shakeCount = 60;
            shakeY = 2;
            alarm[3] = 1;
            areaWidth = (screenWidth * 5) - 144;
            instance_create((_xv + 384) - 48, camera_get_view_y(view_get_camera(0)) + 32, o09_GoHand);
            smoothScroll = true;
            killCount = 0;
            killCountBig = 0;
            genCount = 0;
            sector = 151;
        }
    }
}

var _item = instance_place(x, y, o09__Item);

with (_item)
    instance_destroy();
