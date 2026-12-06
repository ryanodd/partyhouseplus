if (scr07_CheckEnemyFreeze(true, true, false))
{
    if (o07__Game.state == UnknownEnum.Value_1)
        image_index = 6;
    
    exit;
}

if (!scrOnScreenEx(16) && hp == maxHP && !verify(o07_eBossX_Phase3) && (xstart < (camera_get_view_x(view_get_camera(0)) - 16) || xstart > (camera_get_view_x(view_get_camera(0)) + 384 + 16) || ystart < (camera_get_view_y(view_get_camera(0)) - 16) || ystart > (camera_get_view_y(view_get_camera(0)) + 216 + 16)))
{
    x = xstart;
    y = ystart;
    speed = 0;
    exit;
}

event_inherited();
var dist = point_distance(o07_Player.x, o07_Player.y, x, y);

if (instance_exists(o07_Player))
{
    if (!o07_Player.flip)
    {
        if (dist < (o07__Game.screenWidth * 0.75) || hp < maxHP)
        {
            image_index += 0.25;
            
            if (image_index >= 4)
                image_index = 0;
            
            speed = approach(speed, 0.5, 0.02);
            
            if (speed > 0.5)
                speed *= 0.8;
            
            direction -= (angle_difference(direction, point_direction(x, y, o07_Player.x, o07_Player.y)) * 0.1);
            weakSpot = 0;
        }
    }
    else
    {
        image_speed = 0;
        image_index = min(image_index + 0.5, 6);
        speed *= 0.8;
        weakSpot = 4;
    }
}
else
{
    speed = 0;
    image_speed = 0;
    image_index = min(image_index + 0.5, 6);
}

if (instance_place(x + hspeed, y, obj_floor) || instance_place(x + hspeed, y, o07_eGravEater2))
    hspeed *= -1;

if (instance_place(x, y + vspeed, obj_floor) || instance_place(x, y + vspeed, o07_eGravEater2))
    vspeed *= -1;

enum UnknownEnum
{
    Value_1 = 1
}
