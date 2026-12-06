if (z <= 0 && sprite_index != s27_PlayerSad)
{
    z = 0;
    zVel = 0;
    speed = 0;
    sprite_index = s27_PlayerSad;
    
    if (global.attractMode)
    {
        o27__Game.substate += 1;
        o27__Game.miscCount = 360;
    }
}
else if (zVel > -4)
{
    zVel -= 0.1;
}

z += zVel;
var obj = instance_place(x + hspeed, y, obj_floor);

if (verify(obj))
    hspeed = 0;

obj = instance_place(x, y + vspeed, obj_floor);

if (verify(obj))
    vspeed = 0;
