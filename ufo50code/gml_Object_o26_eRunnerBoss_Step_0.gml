event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 216) || o26__Game.state > 99)
{
    hspd = 0;
    hspeed = 0;
    alarm[1] = 120;
    exit;
}

player = instance_nearest(x, y, o26__Player);

if (instance_exists(player))
{
    if (player.ball != -4)
        active = true;
}

if (!active)
{
    hspd = 0;
    hspeed = 0;
    exit;
}

if (state == -1)
{
    direction = 270;
    speed = 2;
    
    if (collision_point(x, y + 26, o26__Wall, false, true))
        state = 0;
}
else if (state == 0)
{
    faceLeft = false;
    direction = 0;
    speed = 2;
    
    if (collision_point(x + 24, y, o26__Wall, false, true))
        state = 1;
}
else if (state == 1)
{
    faceLeft = false;
    direction = 90;
    speed = 2;
    
    if (collision_point(x, y - 26, o26__Wall, false, true))
        state = 2;
}
else if (state == 2)
{
    faceLeft = true;
    direction = 180;
    speed = 2;
    
    if (collision_point(x - 26, y, o26__Wall, false, true))
        state = 3;
}
else if (state == 3)
{
    faceLeft = true;
    direction = 270;
    speed = 2;
    
    if (collision_point(x, y + 26, o26__Wall, false, true))
        state = 0;
}
