if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 150)
    {
        if (instance_exists(o19_Mas) && x > (camera_get_view_x(view_get_camera(0)) + 64) && x < (camera_get_view_x(view_get_camera(0)) + 384) && y > camera_get_view_y(view_get_camera(0)) && y < (camera_get_view_y(view_get_camera(0)) + 216))
            scrSfx(o19_Mas.soundMapEnemyJump, 20);
        
        t = 0;
        image_index = 1;
        state++;
    }
}
else if (state == 1)
{
    x += (2 * face);
    
    if (place_meeting(x + face, y, oBlockPar))
    {
        face *= -1;
        image_index = 0;
        state = 0;
    }
}
