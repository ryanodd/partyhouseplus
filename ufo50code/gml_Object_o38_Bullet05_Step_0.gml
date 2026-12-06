if (tt++ == 5)
{
    tt = 0;
    
    if (blink == 0)
        blink = 1;
    else
        blink = 0;
}

if (place_meeting(x, y, oBlockPar))
{
    var fx = scrFX(s38_WhiteBall, 0.5, x, y);
    fx.depth = -50;
    instance_destroy();
}
else if (t++ == 90)
{
    instance_destroy();
}
