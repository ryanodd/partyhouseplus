if (!instance_exists(o09__Game))
    exit;

player = -4;
dist = 99999;
player = instance_nearest(x, y, o09__Player);

if (instance_exists(player))
    dist = point_distance(x, y, player.x, player.y);
else
    exit;

if (state == -1)
{
    if (miscCount > 0)
        miscCount -= 1;
    else
        state = 1;
}
else if (state == 0)
{
    if (dist < 64)
    {
        with (o09__Game)
            scrSfx(soundChandelierWarn, 80, false, false);
        
        state = -1;
        depth = 0;
        miscCount = 60;
        
        with (o09__Game)
        {
            shakeCount = 10;
            shakeY = 2;
            alarm[3] = 1;
        }
    }
}
else if (state == 1)
{
    if (zVel > -8)
        zVel -= grav;
    
    z += zVel;
    
    if (z <= 0)
    {
        with (o09__Game)
            scrSfx(soundChandelierCrash, 80);
        
        z = 0;
        sprite_index = s09_ChandBreak;
        
        with (o09__Game)
        {
            shakeCount = 10;
            shakeY = 2;
            alarm[3] = 1;
        }
        
        scr09_ShakeItems(x, y, 96);
        
        if (contains == 0)
        {
            obj = instance_create(x, y, o09_iChainsaw);
            obj.z = 1;
            obj.zVel = 3;
        }
        else if (contains == 1)
        {
            obj = instance_create(x, y, o09_iShotgun);
            obj.z = 1;
            obj.zVel = 3;
        }
        
        contains = -1;
        depth = 99999;
        floorCount = floorCountDead;
        alarm[11] = blinkTime;
        var _xv = camera_get_view_x(view_get_camera(0));
        
        if (o09__Game.sector == 28)
        {
            obj = instance_create(_xv - 32, 1936, o09_eKnifer);
            obj.state = -2;
            obj = instance_create(_xv - 96, 1952, o09_eKnifer);
            obj.state = -2;
            obj = instance_create(_xv - 48, 1968, o09_eKnifer);
            obj.state = -2;
        }
        else if (o09__Game.sector == 281)
        {
            obj = instance_create(_xv - 32, 1936, o09__eGrunt);
            obj.state = -2;
            obj = instance_create(_xv - 96, 1952, o09_eBomber);
            obj.state = -2;
            obj = instance_create(_xv - 48, 1968, o09__eGrunt);
            obj.state = -2;
        }
        
        state = 2;
    }
}
else if (floorCount > 0)
{
    floorCount -= 1;
}
else
{
    instance_destroy();
}
