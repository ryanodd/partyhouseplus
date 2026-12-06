if (active && time > 0 && o26__Game.state == 0)
{
    time--;
    
    if (time == 0)
    {
        with (o26__Game)
        {
            muteBGM();
            stateBGM = 0;
            scrSfx(soundRefTimer, 85);
        }
        
        instance_create(x + 16, y + 16, o26_eRef);
        instance_create(camera_get_view_x(view_get_camera(0)) - 96, camera_get_view_y(view_get_camera(0)) + 92, o26_TextOvertime);
    }
    else
    {
        alarm[0] = interval;
    }
}
