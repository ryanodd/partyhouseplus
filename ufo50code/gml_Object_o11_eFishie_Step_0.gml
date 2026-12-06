if (!active)
    exit;

if (t++ == 90)
{
    t = 0;
    spd = 1;
}

spd *= 0.98;
scrMovX(spd * face);

if (place_meeting(x + (spd * face), y, oBlockPar))
    face *= -1;
