if (fearful)
{
    sprite_index = s45_fCatRun;
    image_speed = 0;
    
    if (hspd != 0)
    {
        image_xscale = sign(hspd);
        hspd = sign(hspd) * 3;
    }
    
    y = ystart - abs(lengthdir_x(4, current_time * 0.8));
    
    if (y > yprevious)
        image_index = 0;
    else
        image_index = 1;
}
else if (scoreCashed == 0 && scrOnScreenEx(-8) && x <= (camera_get_view_x(view_get_camera(0)) + 192))
{
    var _givePoints = true;
    
    with (o45__EnemyMoveable)
    {
        if (scrOnScreenEx(16) && hp > 0)
        {
            _givePoints = false;
            break;
        }
    }
    
    if (_givePoints)
    {
        scr45_GainScore(0, 100, x, y);
        scoreCashed = 1;
    }
}
else
{
    sprite_index = s45_fCatSit;
    y = ystart;
    
    if (scoreCashed > 0)
    {
        scoreCashed++;
        visible = scoreCashed % 2;
        
        if (scoreCashed > 60)
            instance_destroy();
    }
}

x += hspd;
