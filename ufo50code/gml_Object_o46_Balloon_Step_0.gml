if (sparkle < 4)
{
    if (tSparkle++ == 4)
    {
        tSparkle = 0;
        var fx = scrFX(s46_Sparkle, 1, x + scrIRandomRange(-8, 8), y + scrIRandomRange(-8, 8));
        fx.depth = depth - 1;
        sparkle++;
    }
}

if (invincible == 1)
{
    if (tt++ == 60)
        invincible = 0;
}

if (xBoost > 0.1)
{
    if (!place_meeting(x + xBoost, y, oBlockPar))
        x += xBoost;
    
    xBoost *= 0.95;
}

if (y < 4)
{
    y = 4;
    vspeed *= -1;
}

var wall = instance_place(x, y, oBlockPar);

if (verify(wall))
{
    x = round(x);
    y = round(y);
    
    while (place_meeting(x, y, oBlockPar))
    {
        x -= lengthdir_x(1, direction);
        y -= lengthdir_y(1, direction);
    }
    
    if (place_meeting(x, y + 1, oBlockPar) || place_meeting(x, y - 1, oBlockPar))
        vspeed *= -1;
    else
        hspeed *= -1;
}

if (t++ == 300)
    instance_destroy();
