event_inherited();
image_index = 1 + sign(vspeed);

if (y > (camera_get_view_y(view_camera[0]) + 216 + 64) || y < (camera_get_view_y(view_camera[0]) - 32) || x < (camera_get_view_x(view_camera[0]) - 32))
    instance_destroy();

if (hp <= 0)
    exit;

if (state == 0)
{
    if (x > (camera_get_view_x(view_get_camera(0)) + 288))
    {
        direction = 180;
        speed = 1;
    }
    else if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 100;
        moveCount = 30;
    }
}
else if (state == 1)
{
    hspeed = max(hspeed - 0.02, -4);
    
    if (y < (camera_get_view_y(view_get_camera(0)) + 108))
        vspeed = min(vspeed + 0.02, 2);
    else
        vspeed = max(vspeed - 0.02, -2);
}
else if (state == 100)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 101;
        moveCount = 30;
    }
}
else if (state == 101)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 1;
        
        if (mode == 1)
            direction = 200;
        else if (mode == 2)
            direction = 160;
        
        moveCount = 60;
    }
}

if (scrOnScreenEx(16))
    shotCount++;
else
    shotCount = 0;

if (sprite_index == s45_eDroneRed && (shotCount % 160) >= 120 && (shotCount % 10) == 0)
{
    with (instance_create(x, y - 16, o45_eBullet))
    {
        with (o45__Game)
            scrSfx(soundEnemyShotBurst, 50);
        
        direction = 180 - clamp(angle_difference(180, point_direction(x, y, o45__pHux.x, o45__pHux.y) + (((other.shotCount % 160) - 140) / 10)), -60, 60);
        image_blend = c_black;
        speed = 4;
        z = 0;
    }
}
