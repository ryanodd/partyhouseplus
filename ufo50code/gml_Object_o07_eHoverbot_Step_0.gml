if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

event_inherited();
var dist = point_distance(o07_Player.x, o07_Player.y, x, y);
var sightline = scrOnScreenEx(16) && collision_line(x, y, o07_Player.x, o07_Player.y, obj_floor, true, false) == -4;

if (state == 0)
{
    if ((x < (camera_get_view_x(view_get_camera(0)) - 24) || x > (camera_get_view_x(view_get_camera(0)) + 384 + 24) || y < (camera_get_view_y(view_get_camera(0)) - 24) || y > (camera_get_view_y(view_get_camera(0)) + 216 + 24)) && (xstart < (camera_get_view_x(view_get_camera(0)) - 24) || xstart > (camera_get_view_x(view_get_camera(0)) + 384 + 24) || ystart < (camera_get_view_y(view_get_camera(0)) - 24) || ystart > (camera_get_view_y(view_get_camera(0)) + 216 + 24)))
    {
        x = xstart;
        y = ystart;
        hp = maxHP;
    }
    
    speed = 0;
    
    if ((dist < 128 && sightline) || hp < maxHP)
    {
        state = 1;
        moveCount = 20;
    }
}
else if (state == 1)
{
    vspeed *= 0.8;
    hspeed *= 0.8;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (o07_Player.x < x)
            hspeed = -3;
        else
            hspeed = 3;
        
        if (o07_Player.y < y)
            vspeed = -2;
        else
            vspeed = 0.5;
        
        if (dist > 240)
            state = 0;
        else
            state = 2;
        
        moveCount = moveCountMax;
    }
}
else if (state == 2)
{
    if (o07_Player.x < x)
    {
        if (hspeed < 0.5)
            hspeed += 0.05;
        else
            hspeed = 0.5;
    }
    else if (hspeed > -0.5)
    {
        hspeed -= 0.05;
    }
    else
    {
        hspeed = -0.5;
    }
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 1;
        moveCount = moveCountMax;
    }
}
else if (state == 3)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        state = 1;
        moveCount = moveCountMax;
    }
}

if (instance_place(x + hspeed, y, obj_floor))
{
    hspeed *= -0.25;
    vspeed *= 0.5;
    
    if (state == 2)
    {
        state = 3;
        vshake = 4;
        moveCount = moveCountMax;
    }
}

if (instance_place(x, y + vspeed, obj_floor))
{
    vspeed *= -0.25;
    hspeed *= 0.5;
    
    if (state == 2)
    {
        state = 3;
        hshake = 4;
        moveCount = moveCountMax;
    }
}
