state = 0;
player = 0;

if (o26__Game.state != -2)
    alarm[0] = 20;

endX = 32;

if (o26__Game.state == 0)
{
    with (o26__Game)
    {
        state = 1;
        endX = camera_get_view_x(view_get_camera(0)) + 384;
        
        if (debugOn)
        {
            if (jumpLevels == 10)
                endX = 3456;
            else
                endX = camera_get_view_x(view_get_camera(0)) + (384 * jumpLevels);
        }
    }
}
else if (o26__Game.state == -2 || o26__Game.state == -21)
{
    alarm[1] = 20;
    o26__Game.state = -21;
}
