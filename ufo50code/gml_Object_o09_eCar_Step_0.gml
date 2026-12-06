if (!instance_exists(o09__Game))
    exit;

if (hspeed < 2)
    hspeed += 0.1;

var _xv = camera_get_view_x(view_get_camera(0));

if (x > (_xv + 384 + 192) && !hasScreeched)
{
    with (o09__Game)
        scrSfx(soundCarScreech, 80);
    
    hasScreeched = true;
}

if (x > (_xv + 384 + 384))
{
    with (o09__Game)
        scrSfx(soundCarCrash, 80);
    
    obj = instance_create(_xv + 384 + 32, camera_get_view_y(view_get_camera(0)) + 160, o09_iPipe);
    obj.grav = 0.1;
    obj.hspeed = -3;
    obj.z = 32;
    obj.zVel = 3;
    obj.spinning = true;
    
    with (o09__Game)
    {
        shakeCount = 60;
        shakeY = 2;
        alarm[3] = 1;
    }
    
    for (i = 0; i < 3; i++)
    {
        obj = instance_create(1808, 112 + (32 * i), o09_Fire);
        obj.hspeed = -2;
        instance_create(1792, 112 + (32 * i), o09_Fire);
    }
    
    instance_destroy();
}
