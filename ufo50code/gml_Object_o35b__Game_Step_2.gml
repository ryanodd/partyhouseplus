if (state == 0 || state == -2 || state == 2)
{
    threshX = 128;
    threshY = 96;
    
    if (o35b__Player.x < (camera_get_view_x(view_get_camera(0)) + threshX))
        set_xview(o35b__Player.x - threshX);
    
    if (o35b__Player.x > ((camera_get_view_x(view_get_camera(0)) + 384) - threshX))
        set_xview((o35b__Player.x - 384) + threshX);
    
    if (o35b__Player.y < (camera_get_view_y(view_get_camera(0)) + threshY))
        set_yview(o35b__Player.y - threshY);
    
    if (o35b__Player.y > ((camera_get_view_y(view_get_camera(0)) + 216) - threshY))
        set_yview((o35b__Player.y - 216) + threshY);
    
    if (camera_get_view_x(view_get_camera(0)) < areaX)
        set_xview(areaX);
    
    if (camera_get_view_x(view_get_camera(0)) > ((areaX + areaWidth) - screenWidth))
        set_xview((areaX + areaWidth) - screenWidth);
    
    if (camera_get_view_y(view_get_camera(0)) < areaY)
        set_yview(areaY);
    
    if (camera_get_view_y(view_get_camera(0)) > ((areaY + areaHeight) - screenHeight))
        set_yview((areaY + areaHeight) - screenHeight);
}
