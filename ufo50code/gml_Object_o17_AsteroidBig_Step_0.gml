event_inherited();

if (state == 0)
{
    hspeed = approach(hspeed, 0, 0.1);
    vspeed = 0.25;
}

if (hp < hpPrev)
{
    y -= 2;
    hpPrev = hp;
}
