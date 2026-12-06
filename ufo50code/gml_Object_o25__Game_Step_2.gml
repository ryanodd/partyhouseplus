follow = o25_Player;

if (state == 0)
    follow = o25_AntMapBlack;

if (state >= 0 && state <= 1 && instance_exists(follow))
{
    threshX = 160;
    threshY = 96;
    
    if (follow.x < (camera_get_view_x(view_get_camera(0)) + threshX))
        set_xview(follow.x - threshX);
    
    if (follow.x > ((camera_get_view_x(view_get_camera(0)) + 384) - threshX))
        set_xview((follow.x - 384) + threshX);
    
    if (follow.y < (camera_get_view_y(view_get_camera(0)) + threshY))
        set_yview(follow.y - threshY);
    
    if (follow.y > ((camera_get_view_y(view_get_camera(0)) + 216) - threshY))
        set_yview((follow.y - 216) + threshY);
    
    if (camera_get_view_x(view_get_camera(0)) < areaX)
        set_xview(areaX);
    
    if (camera_get_view_x(view_get_camera(0)) > ((areaX + areaWidth) - screenWidth))
        set_xview((areaX + areaWidth) - screenWidth);
    
    if (camera_get_view_y(view_get_camera(0)) < areaY)
        set_yview(areaY);
    
    if (camera_get_view_y(view_get_camera(0)) > ((areaY + areaHeight) - screenHeight))
        set_yview((areaY + areaHeight) - screenHeight);
}
