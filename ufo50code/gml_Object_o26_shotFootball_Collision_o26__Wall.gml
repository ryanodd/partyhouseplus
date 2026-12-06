if ((other.y + 8) > y)
{
    if (!bounce)
    {
        vspeed = -vspeed;
        vspeed *= 0.8;
        bounce = true;
    }
    else
    {
        instance_destroy();
    }
}
else
{
    hspeed = -hspeed;
}
