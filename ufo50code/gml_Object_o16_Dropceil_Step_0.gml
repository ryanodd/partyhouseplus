if (!init)
{
    if ((image_yscale % 2) == 0)
        yimg = 0;
    else
        yimg = 1;
    
    if (y < camera_get_view_y(view_get_camera(0)) || y > (camera_get_view_y(view_get_camera(0)) + 224))
        instance_destroy();
    
    init = true;
}

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (t++ >= 15)
        {
            t = 0;
            
            if (oPlayer.x >= xTrig)
                state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 15)
    {
        t = 0;
        var moved = false;
        var tank = instance_place(x, y + 1, oPlayer);
        pdir = dir;
        
        if (dir == -1)
        {
            image_yscale += dir;
            
            if (image_yscale == 1)
                dir = 1;
            
            moved = true;
        }
        
        if (tank)
        {
            if (tank.dir == 270)
            {
                with (tank)
                {
                    var mpcheck = instance_place(x, y + (other.pdir * 16), oBlockPar);
                    
                    if (!mpcheck)
                    {
                        y += (16 * other.pdir);
                        scr16_TankUpdate();
                    }
                }
            }
        }
        
        if (dir == 1 && !moved)
        {
            image_yscale += dir;
            
            if (place_meeting(x, y + 1, oBlockPar))
                dir = -1;
        }
        
        if (yimg == 0)
            yimg = 1;
        else
            yimg = 0;
    }
}
