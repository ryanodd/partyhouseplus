event_inherited();

if (instance_exists(o26_BigBall) || x > (camera_get_view_x(view_get_camera(0)) + 384) || y > (camera_get_view_y(view_get_camera(0)) + 216) || o26__Game.state > 99)
{
    faceLeft = true;
    hspd = 0;
    hspeed = 0;
    alarm[1] = 120;
    exit;
}

if (canTurnCount > 0)
    canTurnCount -= 1;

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

if (state == 0)
{
    direction = rand(1, 360);
    speed = 2;
    state = 1;
}
else if (state == 1)
{
    if (speed > 0)
    {
        speed -= 0.01;
    }
    else
    {
        miscCount = 10;
        state = 2;
    }
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        direction = rand(1, 360);
        speed = 2;
        state = 1;
    }
}

if (instance_exists(player))
{
    if (player.x < x)
    {
        faceLeft = true;
        canTurnCount = 60;
    }
    else
    {
        faceLeft = false;
        canTurnCount = 60;
    }
}
