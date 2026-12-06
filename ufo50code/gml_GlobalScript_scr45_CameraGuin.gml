function scr45_CameraGuin()
{
    var threshX = 160;
    var threshY = 104;
    
    if (state == 3)
    {
        if (instance_exists(o45__pTop))
        {
            if (o45__pTop.x < (camera_get_view_x(view_get_camera(0)) + threshX))
                set_xview(o45__pTop.x - threshX);
            
            if (o45__pTop.x > ((camera_get_view_x(view_get_camera(0)) + 384) - threshX))
                set_xview((o45__pTop.x - 384) + threshX);
            
            if (o45__pTop.yVel != 0)
            {
                if (o45__pTop.y < (camera_get_view_y(view_get_camera(0)) + threshY))
                    set_yview(camera_get_view_y(view_get_camera(0)) - o45__pTop.walkSpeed);
                
                if (o45__pTop.y > ((camera_get_view_y(view_get_camera(0)) + 216) - threshY))
                    set_yview(camera_get_view_y(view_get_camera(0)) + o45__pTop.walkSpeed);
            }
            
            if (camera_get_view_x(view_get_camera(0)) < areaX)
                set_xview(areaX);
            
            if (camera_get_view_x(view_get_camera(0)) > ((areaX + areaWidth) - screenWidth))
                set_xview((areaX + areaWidth) - screenWidth);
            
            if (camera_get_view_y(view_get_camera(0)) < areaY)
                set_yview(areaY);
            
            if (camera_get_view_y(view_get_camera(0)) > ((areaY + areaHeight) - screenHeight))
                set_yview((areaY + areaHeight) - screenHeight);
        }
    }
    else if (state == 31)
    {
        with (o45__EnemyShot)
            instance_destroy();
        
        if (instance_exists(o45__pTop))
        {
            if (moveDir == 90 || moveDir == 270)
            {
                if (camera_get_view_x(view_get_camera(0)) < areaX)
                    set_xview(camera_get_view_x(view_get_camera(0)) + 1);
                else if (o45__pTop.x < (camera_get_view_x(view_get_camera(0)) + threshX))
                    set_xview(camera_get_view_x(view_get_camera(0)) - 1);
                
                if (camera_get_view_x(view_get_camera(0)) > ((areaX + areaWidth) - screenWidth))
                    set_xview(camera_get_view_x(view_get_camera(0)) - 1);
                else if (o45__pTop.x > ((camera_get_view_x(view_get_camera(0)) + 384) - threshX))
                    set_xview(camera_get_view_x(view_get_camera(0)) + 1);
            }
            else if (moveDir == 0 || moveDir == 180)
            {
                if (camera_get_view_y(view_get_camera(0)) < areaY)
                    set_yview(camera_get_view_y(view_get_camera(0)) + 1);
                
                if (camera_get_view_y(view_get_camera(0)) > ((areaY + areaHeight) - screenHeight))
                    set_yview(camera_get_view_y(view_get_camera(0)) - 1);
            }
        }
    }
    
    set_view(round(camera_get_view_x(view_get_camera(0))), round(camera_get_view_y(view_get_camera(0))));
}
