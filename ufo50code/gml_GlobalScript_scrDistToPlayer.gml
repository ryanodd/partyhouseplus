function scrDistToPlayer()
{
    if (instance_exists(oPlayer))
        return point_distance(oPlayer.x, oPlayer.y, x, y);
    else
        return 99999;
}
