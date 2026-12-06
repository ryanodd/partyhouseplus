if (scr07_CheckEnemyFreeze(true, true, true))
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
        if (instance_exists(o07_Player) && point_distance(x, y, o07_Player.x, o07_Player.y) > 640)
            shotCount = shotCountMax;
    }
}
else
{
    if (instance_exists(o07_Player))
    {
        if (scrOnScreenEx(64))
        {
            with (o07__Game)
                scrSfx(soundEnemySlowshot, 40, false, false);
        }
        
        var obj = instance_create(round(x + (8 * image_xscale)), round(y), o07__EnemyShot);
        obj.direction = 90 - (90 * image_xscale);
        obj.speed = 1;
        obj.sprite_index = s07_eShotSlow;
    }
    
    shotCount = shotCountMax;
}
