var _move = true;

if (!basicMovement)
    _move = false;

if (freezeOnHit && hitstun > 0)
    _move = false;

if (_move)
{
    ysp = approach(ysp, yspmax, ugrav);
    xx += xsp;
    yy += ysp;
    x = round(xx);
    y = round(yy);
}

if (hitstun)
    hitstun--;

if (passThroughDestroy)
{
    if (spawnSide == 1)
    {
        if (x < -32 || x > 584)
            instance_destroy();
    }
    else if (x > 416 || x < -200)
    {
        instance_destroy();
    }
    
    if (y < -100 || y > (room_height + 100))
        instance_destroy();
}
