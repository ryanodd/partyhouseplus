event_inherited();

if (moveCount > 0)
{
    moveCount -= 1;
}
else
{
    if (vspeed < 0)
        vspeed = 0.1;
    else
        vspeed = -0.1;
    
    moveCount = rand(60, 120);
}

if (x < 32)
    hspeed = 0.2;
else if (x > 352)
    hspeed = -0.2;

if (y < 120)
    vspeed = 0.1;
else if (y > 192)
    vspeed = -0.1;
