hspeed = dcos(moveCount) * 0.1;
moveCount += 6;

if (t++ > 2)
    t = 0;

if (collide)
{
    if (place_meeting(x, y, obj_floor) || place_meeting(x, y, o10_bgSurface))
    {
        instance_destroy();
        exit;
    }
}

if (life-- <= 0)
    instance_destroy();
