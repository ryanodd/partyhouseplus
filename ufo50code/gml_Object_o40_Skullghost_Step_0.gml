if (state == 0)
{
    if (x >= (camera_get_view_x(view_get_camera(0)) + 64) && x < ((camera_get_view_x(view_get_camera(0)) + 384) - 64) && y >= (camera_get_view_y(view_get_camera(0)) + 16) && y < ((camera_get_view_y(view_get_camera(0)) + 216) - 16) && !(xm == 5 && ym == 0))
        state = 1;
    else
        state = 10;
}
else if (state == 1)
{
    if (t++ >= 180)
    {
        t = 0;
        state++;
    }
}
else if (state == 2)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            if ((x + 16) > oPlayer.x)
                x -= 8;
            else
                x += 8;
            
            if ((y + 16) > oPlayer.y)
                y -= 8;
            else
                y += 8;
            
            x = clamp(x, camera_get_view_x(view_get_camera(0)) + 64, (camera_get_view_x(view_get_camera(0)) + 384) - 64);
            y = clamp(y, camera_get_view_y(view_get_camera(0)) + 16, (camera_get_view_y(view_get_camera(0)) + 216) - 16);
        }
    }
    
    var p = instance_place(x, y, oPlayer);
    
    if (p)
    {
        if (p.state < 8 && instance_exists(o40_Mas))
        {
            if (instance_exists(o40_PlayerAtt))
            {
                with (o40_PlayerAtt)
                    instance_destroy();
            }
            
            o40_Mas.life = 0;
            o40_Mas.reSpawn = 1;
            
            with (p)
                instance_destroy();
        }
    }
}
