if (!instance_exists(o26__Enemy))
{
    if (stateBGM == 5 || level == 8)
    {
        muteBGM();
        stateBGM = 0;
    }
    
    var _timer = instance_nearest(camera_get_view_x(view_get_camera(0)) + 176, camera_get_view_y(view_get_camera(0)), o26_Timer);
    
    if (verify(_timer))
    {
        with (_timer)
        {
            active = false;
            alarm[0] = -1;
        }
        
        timerScore = _timer.time * 100;
        timerScoreCount = timerScoreCountMax;
        debugTimerX = _timer.x - camera_get_view_x(view_get_camera(0));
        debugTimerY = _timer.y - camera_get_view_y(view_get_camera(0));
    }
    
    with (o26__EnemyRef)
    {
        instance_create(x, y, oFX_CloudPuff);
        global.solutionState = false;
        instance_destroy();
    }
    
    with (o26__EnemyShot)
        instance_destroy();
    
    with (o26_TextOvertime)
        instance_destroy();
    
    endOfLevel = true;
    
    if (endWorld)
        alarm[9] = 600;
    else if (debugOn)
        alarm[11] = 1;
    else
        alarm[11] = 300;
}
