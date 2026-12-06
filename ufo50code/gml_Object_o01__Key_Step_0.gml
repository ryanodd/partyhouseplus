if (vspeed < maxVel)
    vspeed += grav;
else
    vspeed = maxVel;

var obj = instance_place(x, y + vspeed, obj_floor);

if (instance_exists(obj))
{
    vspeed = 0;
    y = obj.y - 8;
}

obj = instance_place(x, y + vspeed, o01_Spikes);

if (instance_exists(obj))
{
    vspeed = 0;
    y = obj.y - 8;
}
