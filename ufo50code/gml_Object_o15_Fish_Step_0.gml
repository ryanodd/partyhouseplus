if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;

if (state == 0)
    speed = 1;

if (instance_place(x + hspeed, y, obj_floor))
    hspeed = -hspeed;

if (instance_place(x + hspeed, y, o15_Fish))
    hspeed = -hspeed;

if (instance_place(x + hspeed, y, o15_CloudMine))
    hspeed = -hspeed;

if (hspeed > 0)
    faceLeft = false;
else
    faceLeft = true;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;
