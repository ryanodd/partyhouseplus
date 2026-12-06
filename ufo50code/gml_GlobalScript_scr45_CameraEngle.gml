function scr45_CameraEngle()
{
    var threshX = 160;
    var threshY = 96;
    
    if (instance_exists(o45__pEngle))
    {
        if (o45__pEngle.x < (camera_get_view_x(view_get_camera(0)) + threshX))
            set_xview(round(o45__pEngle.x - threshX));
        
        if (o45__pEngle.x > ((camera_get_view_x(view_get_camera(0)) + 384) - threshX))
            set_xview(round((o45__pEngle.x - 384) + threshX));
        
        if (o45__pEngle.y < (camera_get_view_y(view_get_camera(0)) + threshY))
            set_yview(round(o45__pEngle.y - threshY));
        
        if (o45__pEngle.y > ((camera_get_view_y(view_get_camera(0)) + 216) - threshY))
            set_yview(round((o45__pEngle.y - 216) + threshY));
        
        set_view(clamp(camera_get_view_x(view_get_camera(0)), areaX, (areaX + areaWidth) - screenWidth), clamp(camera_get_view_y(view_get_camera(0)), areaY, (areaY + areaHeight) - screenHeight));
    }
}
