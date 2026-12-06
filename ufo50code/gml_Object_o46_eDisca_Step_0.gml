event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (place_meeting(x + xspeed, y, oBlockPar))
    xspeed *= -1;

if (place_meeting(x, y + yspeed, oBlockPar))
    yspeed *= -1;

x += xspeed;
y += yspeed;

if (instance_place(x, y, oBlockPar))
{
    scr46_FxPuff(x, y, 0);
    instance_destroy();
}
