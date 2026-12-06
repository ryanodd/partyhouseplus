var landed = false;
var obj = instance_place(x, y + max(1, vspeed), obj_floor);

if (instance_exists(obj))
{
    landed = true;
    vspeed = 0;
    y = obj.y - 8;
}

obj = instance_place(x, y + max(1, vspeed), o01_Spikes);

if (instance_exists(obj))
{
    y = obj.y - 8;
    instance_create(x, y, o01_fxFire);
    instance_destroy();
    exit;
}

if (!landed)
{
    if (vspeed < maxVel)
        vspeed = min(vspeed + grav, maxVel);
}

if (inactiveCount > 0)
{
    inactiveCount--;
    
    if (inactiveCount == 0 && place_meeting(x, y, o01__Player))
        inactiveCount = 18;
}
