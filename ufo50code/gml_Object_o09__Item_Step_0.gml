if (throwerCount > 0)
    throwerCount -= 1;

if (hittableCount > 0)
{
    hittableCount -= 1;
    
    if (hittableCount == 0)
        hittable = true;
}

if (deathDrop)
{
    if (z > 0)
    {
        if (zVel > -3)
            zVel -= grav;
        
        z += zVel;
        
        if (z <= 0)
            vspeed = zVel * -1;
    }
    
    if (z <= 0)
    {
        z = 0;
        zVel = 0;
        
        if (vspeed < 3)
            vspeed += grav;
    }
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 216 + 32))
    {
        speed = 0;
        hp = 0;
    }
    
    exit;
}

if (zVel > -3)
    zVel -= grav;

z += zVel;

if (z <= 0)
{
    if (explode == 1)
    {
        scr09_CreateExplosion(x, y);
        instance_destroy();
    }
    else if (explode == 2)
    {
        instance_create(x, y, o09__AcidPuddle);
        instance_destroy();
    }
    else
    {
        z = 0;
        
        if (abs(zVel) < 1)
        {
            zVel = 0;
            speed = approach(speed, 0, 0.5);
            
            if (speed == 0)
            {
                if (floorCount > 0)
                    floorCount -= 1;
                else if (hp <= 0)
                    instance_destroy();
            }
        }
        else
        {
            if (bounceSound > 0)
            {
                if (type == 0)
                {
                    with (o09__Game)
                        scrSfx(soundHitTrashcan[scrIRandom(2)], 50, false, false);
                }
                else if (type == 1 && subtype == 4)
                {
                    with (o09__Game)
                        scrSfx(soundKnifeBounce, 50, false, false);
                }
                
                bounceSound--;
            }
            
            zVel = -zVel * 0.8;
            speed *= 0.5;
        }
    }
}

if (z > 0)
{
    obj = instance_place(x + hspeed, y, o09_WallSide);
    
    if (instance_exists(obj))
    {
        if (instance_number(o09__Item) > 99 || destroyOnHit)
        {
            instance_destroy();
        }
        else
        {
            hspeed = -hspeed;
            grav = 0.25;
        }
    }
    
    var _xv = camera_get_view_x(view_get_camera(0));
    
    if (x < (_xv - 32))
        instance_destroy();
    
    if (x > (_xv + 384 + 32))
        instance_destroy();
}
else
{
    if (ignoreCollisionsUntilLanded)
    {
        if (instance_place(x + hspeed, y, o09_WallSide))
            hspeed = 0;
    }
    
    if (vspeed < 0)
    {
        if (instance_place(x, (y - 32) + vspeed, o09_WallTop))
            vspeed = 0;
    }
    else if (instance_place(x, y + vspeed, o09_WallTop))
    {
        vspeed = 0;
    }
}

if (ignoreCollisionsUntilLanded && z == 0 && speed == 0)
    ignoreCollisionsUntilLanded = true;
