event_inherited();

if (team == 1)
{
    if (flightY == 0)
    {
        animFreq = 12;
        sprite_index = s50_BomberTiredRed;
    }
    else
    {
        animFreq = 4;
        sprite_index = s50_BomberRed;
    }
}
else if (flightY == 0)
{
    animFreq = 12;
    sprite_index = s50_BomberTiredBlue;
}
else
{
    animFreq = 4;
    sprite_index = s50_BomberBlue;
}
