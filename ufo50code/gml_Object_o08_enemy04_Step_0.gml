if (speed > 1)
    speed *= 0.97;
else
    speed = 1;

if (tWarn++ >= 10)
    tWarn = 0;

if (y < -256 || y > (room_height + 256) || x < -256 || x > (room_width + 256))
{
    instance_destroy();
    exit;
}

event_inherited();
