if (!instance_exists(o09__Game))
    exit;

var _xv = camera_get_view_x(view_get_camera(0));

if (o09__Game.sector == 1)
{
    instance_create(x, y, o09_eGruntFence);
    instance_destroy();
}
else if (o09__Game.sector == 2)
{
    with (o09__Game)
        scrSfx(soundCarHonk, 80);
    
    instance_create(640, 160, o09_eCar);
    instance_create(_xv + 8, camera_get_view_y(view_get_camera(0)) + 84 + 32, o09_LookOut);
    instance_destroy();
}
else if (o09__Game.sector == 8)
{
    obj = instance_create(_xv - 24, 632, o09__eGrunt);
    obj.state = -2;
    obj = instance_create(_xv - 32, 648, o09_eKnifer);
    obj.state = -2;
    instance_destroy();
}
else if (o09__Game.sector == 9)
{
    obj = instance_create(_xv - 24, 632, o09__eGrunt);
    obj.state = -2;
    obj = instance_create(_xv - 32, 648, o09_eKnifer);
    obj.state = -2;
    instance_destroy();
}
else if (o09__Game.sector == 13)
{
    instance_create(272, 1008, o09_eSnailDrop);
    instance_destroy();
}
else if (o09__Game.sector == 14)
{
    instance_create(512, 992, o09_eGruntPit);
    instance_create(752, 976, o09_eSnailDrop);
    instance_destroy();
}
else if (o09__Game.sector == 16)
{
    instance_create(2640, 976, o09_eSnailDrop);
    instance_create(2640, 1040, o09_eSnailDrop);
    instance_create(2816, 1008, o09_eSnailDrop);
    instance_destroy();
}
else if (o09__Game.sector == 20)
{
    obj = instance_create(-16, 1456, o09__eGrunt);
    obj.state = -2;
    obj = instance_create(-32, 1472, o09_eKarate);
    obj.state = -2;
    obj = instance_create(-24, 1496, o09__eGrunt);
    obj.state = -2;
    instance_destroy();
}
else if (o09__Game.sector == 21)
{
    with (o09__Game)
        scrSfx(soundGlassShatter, 70);
    
    obj = instance_create(432, 1436, o09_eClown);
    obj.state = 299;
    obj.ignoreCollisionUntilLanded = true;
    instance_create(416, 1408, o09_WindowBreak);
    
    with (obj)
    {
        instance_create(x, y - 16, o09_iGlassPiece);
        instance_create(x - 16, y + 16, o09_iGlassPiece);
        instance_create(x + 16, y + 16, o09_iGlassPiece);
    }
    
    obj = instance_create(352, 1436, o09_eClown);
    obj.state = 299;
    obj.ignoreCollisionUntilLanded = true;
    instance_create(336, 1408, o09_WindowBreak);
    
    with (obj)
    {
        instance_create(x, y - 16, o09_iGlassPiece);
        instance_create(x - 16, y + 16, o09_iGlassPiece);
        instance_create(x + 16, y + 16, o09_iGlassPiece);
    }
    
    obj = instance_create(240, 1496, o09__eGrunt);
    obj.state = -2;
    obj = instance_create(224, 1504, o09_eBomber);
    obj.state = -2;
    obj = instance_create(232, 1512, o09__eGrunt);
    obj.state = -2;
    instance_destroy();
}
else if (o09__Game.sector == 22)
{
    with (o09_BeachWall)
        alarm[0] = 1;
    
    instance_destroy();
}
else if (o09__Game.sector == 23)
{
    with (o09__Game)
        scrSfx(soundFishmanEmerge, 70);
    
    obj = instance_create(x, y + 16 + 20, o09_eFishman);
    
    with (obj)
    {
        state = 299;
        speed = 2;
        ignoreCollisionUntilLanded = true;
        instance_create(x, y, o09_fxSplash);
    }
    
    instance_destroy();
}
else if (o09__Game.sector == 25)
{
    with (o09__Game)
        scrSfx(soundOceanWave, 70);
    
    instance_create(x, 1952, o09_WaveGen);
    instance_destroy();
}
else if (o09__Game.sector == 26)
{
    if (x == 816)
    {
        with (o09__Game)
            scrSfx(soundOceanWave, 70);
        
        obj = instance_create(x, 1952, o09_WaveGen);
        obj.val = 1;
    }
    else if (x == 928)
    {
        with (o09__Game)
            scrSfx(soundOceanWave, 70);
        
        obj = instance_create(x, 1952, o09_WaveGen);
        obj.val = 2;
    }
    else
    {
        with (o09__Game)
            scrSfx(soundOceanWave, 70);
        
        obj = instance_create(x, 1952, o09_WaveGen);
        obj.val = 3;
        obj = instance_create(x + 96, 1952, o09_WaveGen);
        obj.val = 4;
        obj = instance_create(1216, 1864, o09_eAlienAppear1);
        obj.alarm[0] = 120;
        obj = instance_create(1472, 1864, o09_eAlienAppear1);
        obj.alarm[0] = 150;
        obj.faceLeft = true;
        obj = instance_create(1472, 1920, o09_eAlienAppear1);
        obj.alarm[0] = 180;
        obj.faceLeft = true;
    }
    
    instance_destroy();
}
else if (o09__Game.sector == 29)
{
    obj = instance_create(_xv - 16, 1936, o09_eClown);
    obj.state = -2;
    obj = instance_create(_xv - 16 - 24, 1952, o09_eClown);
    obj.state = -2;
    obj = instance_create(_xv - 16 - 8, 1968, o09_eClown);
    obj.state = -2;
    instance_destroy();
}
