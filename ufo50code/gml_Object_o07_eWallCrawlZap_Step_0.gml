if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

event_inherited();

if (direction == 90)
{
    if (!collision_point(x - (24 * image_xscale), y - 1, obj_floor, false, true))
        direction = 270;
    
    if (instance_place(x, y - 1, obj_floor))
        direction = 270;
}
else if (direction == 270)
{
    if (!collision_point(x - (24 * image_xscale), y + 1, obj_floor, false, true))
        direction = 90;
    
    if (instance_place(x, y + 1, obj_floor))
        direction = 90;
}

if (shotCount > 0)
{
    shotCount -= 1;
    
    if (shotCount <= 20 && (shotCount % 10) == 0)
    {
        instance_create((x + (16 * image_xscale)) - (shotCount * 0.2 * image_xscale), y + scrIRandomRange(-shotCount * 0.2, shotCount * 0.2), oFX_StarRotate);
    }
    else if (shotCount > 20)
    {
        if (instance_exists(o07_Player) && point_distance(x, y, o07_Player.x, o07_Player.y) > 128)
            shotCount = max(shotCount, 10);
    }
}
else
{
    if (scrOnScreenEx(48))
    {
        with (o07__Game)
            scrSfx(soundEnemyZap, 50, false, false);
    }
    
    var _n = 60;
    speed = 0;
    alarm[0] = 60;
    
    for (var _i = 0; _i < 8; _i++)
    {
        var zap = instance_create((x + (8 * image_xscale) + (_i * 32 * image_xscale)) - (32 * (image_xscale == -1)), y - 8, o07_eElec);
        zap.alarm[0] = _n;
        
        with (zap)
        {
            if (place_meeting(x, y, obj_floor))
                _i = 9;
        }
    }
    
    shotCount = shotCountMax;
}
