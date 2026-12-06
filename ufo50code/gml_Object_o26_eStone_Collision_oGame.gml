if (o26__Game.state == 0 && !instance_exists(o26_BigBall) && x < (camera_get_view_x(view_get_camera(0)) + 384))
{
    direction = 315;
    speed = speedMax;
    
    with (other)
        instance_destroy();
}
