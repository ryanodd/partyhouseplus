if (invincibility > 0)
    invincibility--;

if (blink > 0)
    blink--;

if (instance_exists(o17_Player))
{
    targetX = o17_Player.x + offX;
    targetY = o17_Player.y + offY;
}

if (mode == 0)
{
    var dist = distance_to_point(targetX, targetY);
    
    if (dist > 3)
        move_towards_point(targetX, targetY, 3);
    else if (dist > 0)
        move_towards_point(targetX, targetY, dist);
}
else
{
    var dist = 9999;
    var enemy = instance_nearest(targetX, targetY, oEnemy);
    
    if (instance_exists(enemy))
    {
        if (enemy.y >= 0)
            dist = distance_to_point(enemy.x, enemy.y + (enemy.sprite_height / 2) + 4);
    }
    
    if (dist < 96)
    {
        if (dist < 2)
            speed = 0;
        else if (dist < 4)
            move_towards_point(enemy.x, enemy.y + (enemy.sprite_height / 2) + 4, 1);
        else if (dist < 8)
            move_towards_point(enemy.x, enemy.y + (enemy.sprite_height / 2) + 4, 2);
        else
            move_towards_point(enemy.x, enemy.y + (enemy.sprite_height / 2) + 4, 3);
    }
    else
    {
        dist = distance_to_point(targetX, targetY);
        
        if (dist > 3)
            move_towards_point(targetX, targetY, 3);
        else if (dist > 0)
            move_towards_point(targetX, targetY, dist);
    }
}

x = clamp(x, camera_get_view_x(view_get_camera(0)) + 8, (camera_get_view_x(view_get_camera(0)) + 384) - 8);
y = clamp(y, camera_get_view_y(view_get_camera(0)) + 8, (camera_get_view_y(view_get_camera(0)) + 216) - 8);
n = 0;

if (instance_exists(o17_Player))
{
    if (o17_Player.focusCount < o17_Player.focusCountMax)
    {
        if (pos == -1)
            n = 1;
        else
            n = 2;
    }
}
