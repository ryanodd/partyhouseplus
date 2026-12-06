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
