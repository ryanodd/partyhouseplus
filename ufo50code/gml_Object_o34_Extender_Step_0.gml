if (t++ >= 120)
{
    t = 0;
    
    if (stateA == 0)
    {
        if (countA >= 9)
        {
            scrSfx(sfx_special_loop00, 89, true, false);
            instance_create(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 216 + 32, o34_Balloon);
            stateA++;
        }
        
        if (camera_get_view_x(view_get_camera(0)) >= 2800)
            stateA++;
    }
    
    if (stateB == 0)
    {
        if (instance_number(o34_Cloud) == 0)
        {
            scrSfx(sfx_special_loop00, 89, true, false);
            instance_create((camera_get_view_x(view_get_camera(0)) + 192) - 48, camera_get_view_y(view_get_camera(0)) + 216 + 32, o34_Balloon);
            instance_create(camera_get_view_x(view_get_camera(0)) + 192 + 48, camera_get_view_y(view_get_camera(0)) + 216 + 32, o34_Balloon);
            stateB++;
        }
    }
}
