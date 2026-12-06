obj = instance_nearest(x, y, o09__Player);

if (instance_exists(obj) && state == ESTATE_WAIT_FOR_PLAYER_UNIQUE)
{
    if (obj.y > (y - 96) && abs(obj.x - x) < 64)
        event_user(1);
}
