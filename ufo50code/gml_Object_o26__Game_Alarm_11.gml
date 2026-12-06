with (o26__Player)
{
    event_user(6);
    state = 99;
}

with (o26_SoccerBall)
{
    player = -4;
    
    if (x < (camera_get_view_x(view_get_camera(0)) + 384))
    {
        with (o26_SoccerCol)
            instance_destroy();
        
        instance_destroy();
    }
}

with (o26_EnemyDead)
    instance_destroy();

with (o26__cFood)
    instance_destroy();

level += 1;
bigBallReady = 0;

if (debugOn)
{
    if (jumpLevels == 10)
        scrActivateRegion(3456, camera_get_view_y(view_get_camera(0)) - 96, 384, 408, true);
    else
        scrActivateRegion(camera_get_view_x(view_get_camera(0)) + (384 * jumpLevels), camera_get_view_y(view_get_camera(0)) - 96, 384, 408, true);
}
else
{
    scrActivateRegion(camera_get_view_x(view_get_camera(0)) + 384, camera_get_view_y(view_get_camera(0)) - 96, 384, 408, true);
}

if (charsel == 0)
{
    obj = instance_create(o26_Player1.x, o26_Player1.y - 256, o26_BigBallTop);
    obj.visible = o26_Player1.visible;
    obj = instance_create(o26_Player1.x, o26_Player1.y + 256, o26_BigBallBottom);
    obj.visible = o26_Player1.visible;
}

if (numPlayers == 2 || charsel == 1)
{
    obj = instance_create(o26_Player2.x, o26_Player2.y - 256, o26_BigBallTop);
    obj.player = 1;
    obj.visible = o26_Player2.visible;
    obj = instance_create(o26_Player2.x, o26_Player2.y + 256, o26_BigBallBottom);
    obj.player = 1;
    obj.visible = o26_Player2.visible;
}
