event_inherited();

if (!init)
{
    if (image_angle == 0)
    {
        if (place_meeting(x, y + 16, obj_floor))
        {
            type = 4;
            image_angle = 0;
        }
        else if (place_meeting(x, y - 16, obj_floor))
        {
            type = 7;
            image_angle = 180;
        }
        else if (place_meeting(x + 16, y, obj_floor))
        {
            type = 6;
            image_angle = 90;
        }
        else if (place_meeting(x - 16, y, obj_floor))
        {
            type = 5;
            image_angle = 270;
        }
    }
    
    init = true;
}

if (global.g10_bosslightExists)
    exit;

if (global.g10_playerIsDead && shotCount >= 20)
    shotCount = shotCountMax;

if (!instance_exists(o10_Player))
    exit;

if (point_distance(x + 8, y + 8, o10_Player.x, o10_Player.y) < 128 || shotCount < 20)
{
    var _dir = point_direction(x, y, o10_Player.x, o10_Player.y);
    
    if (abs(angle_difference(image_angle + 90, _dir)) <= 91)
    {
        if (shotCount > 0)
            shotCount--;
    }
    else
    {
        shotCount = shotCountMax * 0.5;
        image_speed = 0.1;
    }
}

if (shotCount < 20)
{
    image_speed = 0;
    image_index = ((shotCount div 4) % 2) + 1;
}

if (shotCount == 0)
{
    if (instance_number(o10__EnemyShot) < 3)
    {
        scrSfx(sfx_shot11, 30, false, false);
        var obj = instance_create(x + lengthdir_x(8, image_angle + 90), y + lengthdir_y(8, image_angle + 90), o10__EnemyShot);
        obj.direction = point_direction(obj.x, obj.y, o10_Player.x, o10_Player.y);
        obj.speed = 1;
    }
    
    shotCount = ceil(shotCountMax + (scrIRandom(shotCountMax) * (hp / hpMax)));
    image_index = 2;
    image_speed = 0.1;
}

image_speed = clamp((1 - (shotCount / (shotCountMax * 2))) * 0.2, 0, 0.5);
