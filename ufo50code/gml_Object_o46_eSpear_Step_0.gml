event_inherited();

if (speed < 4)
{
    speed *= 1.1;
    speed = min(speed, 4);
}

if (position_meeting(x - 8, y, oBlockPar))
    instance_destroy();
