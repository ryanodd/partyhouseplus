function scr34_playerfind(arg0, arg1)
{
    if (!instance_exists(oPlayer))
        return -1;
    else
        return instance_nearest(arg0, arg1, oPlayer);
}
