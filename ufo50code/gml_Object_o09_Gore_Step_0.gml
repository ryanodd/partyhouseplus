if (tDelay > 0)
{
    tDelay--;
    exit;
}

visible = true;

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
    var _fx = instance_create(x, y, o09_fxBlood);
    _fx.sprite_index = myBloodSprite;
    instance_destroy();
}
