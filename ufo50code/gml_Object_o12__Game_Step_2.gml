if (story < 26)
{
    if (instance_exists(angel))
        player = angel;
    else
        player = party[0];
    
    if (instance_exists(player))
        set_view(player.x - 192, player.y - 112);
    
    set_view(clamp(camera_get_view_x(view_get_camera(0)), areaX, (areaX + areaWidth) - 384), clamp(camera_get_view_y(view_get_camera(0)), areaY, (areaY + areaHeight) - 216));
}
else if (shakeCount > 0)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        if (floor(shakeCount % 2) == 0)
            set_yview(camera_get_view_y(view_get_camera(0)) + 2);
        else
            set_yview(camera_get_view_y(view_get_camera(0)) - 2);
        
        shakeCount += 1;
        miscCount = 4;
    }
}
