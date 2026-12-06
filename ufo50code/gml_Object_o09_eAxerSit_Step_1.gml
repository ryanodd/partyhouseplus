obj = instance_nearest(x, y, o09__Player);

if (instance_exists(obj) && state == -3)
{
    if (obj.y > (y - 96) && abs(obj.x - x) < 64)
        event_user(1);
}
