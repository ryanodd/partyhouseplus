if ((hspeed > 0 && x > (origX + endChangeX)) || (hspeed < 0 && x < (origX + endChangeX)))
{
    scr09_RecreatePlayers();
    instance_destroy();
}
