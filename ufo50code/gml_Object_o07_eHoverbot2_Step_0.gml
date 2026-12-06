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
    vspeed = 0.5;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        if (dist > 120)
        {
            if (o07_Player.x < x)
                hspeed = -2;
            else
                hspeed = 2;
            
            if (o07_Player.y < y)
                vspeed = -2;
            else
                vspeed = -0.2;
        }
        else
        {
            if (o07_Player.x > x)
                hspeed = -1;
            else
                hspeed = 1;
            
            if (o07_Player.y > y)
                vspeed = -1;
            else
                vspeed = -0.2;
        }
        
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
        with (o07__Game)
            scrSfx(soundEnemyHomingShot, 40, false, false);
        
        instance_create(x, y, o07_eHoming);
        state = 1;
        moveCount = moveCountMax;
    }
}

if (instance_place(x + hspeed, y, obj_floor))
    hspeed = 0;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;
