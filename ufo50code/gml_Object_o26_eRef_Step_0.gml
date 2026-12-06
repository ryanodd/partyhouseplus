if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 312))
    exit;

var playerNearest = instance_nearest(x, y, o26__Player);

if (verify(playerNearest))
{
    if (playerNearest.dead)
    {
        if (playerNearest.otherPlayer != -4)
            playerNearest = playerNearest.otherPlayer;
    }
}

if (state == -1)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        with (o26__Game)
        {
            mute(soundRefTimer);
            scrBGM(bgm26_overtime);
            stateBGM = 5;
        }
        
        state = 0;
        blinkToggle = true;
        alarm[0] = -1;
    }
}
else if (state == 0)
{
    speed = 0;
    
    if (verify(playerNearest))
        state = 1;
}
else if (state == 1)
{
    if (!verify(playerNearest))
        state = 0;
    else if (point_distance(x, y, playerNearest.x, playerNearest.y) > 8)
        move_towards_point(playerNearest.x, playerNearest.y, 0.5);
}
