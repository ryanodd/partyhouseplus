if (!active)
{
    if (instance_exists(o06_zPlayer))
    {
        if (distance_to_point(o06_zPlayer.x, o06_zPlayer.y) > 8)
        {
            active = true;
            alarm[0] = 1;
        }
    }
}
