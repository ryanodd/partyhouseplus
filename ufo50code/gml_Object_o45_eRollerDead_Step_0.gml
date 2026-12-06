direction = 180;

if (atRest)
{
    if (sprite_index == s45_eSki)
    {
        speed = approach(speed, 8, 0.1);
        
        if (scrIRandomRange(0, 10) == 1)
            instance_create(x + scrIRandomRange(-16, 32), y + scrIRandomRange(-24, -12), scrChoose(oFX_ExplosionSmall));
    }
    else
    {
        speed = 16;
    }
    
    if (x < (o45__Game.areaX - 64))
        instance_destroy();
    
    exit;
}
else
{
    speed = 1;
}

if (zVel > -4)
    zVel -= grav;

z += zVel;

if (z <= 0)
{
    if (abs(zVel) < 1)
    {
        z = 0;
        zVel = 0;
        atRest = true;
    }
    else
    {
        zVel = -zVel * 0.5;
    }
}
