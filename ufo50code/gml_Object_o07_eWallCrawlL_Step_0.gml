if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

event_inherited();
var shotOffset = 1;

if (sprite_index == s07_eWallCrawlR)
    shotOffset = -1;

if (direction == 90)
{
    if (!collision_point(x - (24 * shotOffset), y - 1, obj_floor, false, true))
        direction = 270;
    
    if (instance_place(x, y - 1, obj_floor))
        direction = 270;
}
else if (direction == 270)
{
    if (!collision_point(x - (24 * shotOffset), y + 1, obj_floor, false, true))
        direction = 90;
    
    if (instance_place(x, y + 1, obj_floor))
        direction = 90;
}

if (shotCount > 0)
{
    shotCount -= 1;
    
    if (shotCount <= 20 && (shotCount % 10) == 0)
        instance_create(x + ((16 - (shotCount * 0.2)) * shotOffset), y + scrIRandomRange(-shotCount * 0.2, shotCount * 0.2), oFX_StarRotate);
    else if (shotCount > 20 && instance_exists(o07_Player) && ((shotOffset == 1 && o07_Player.x < (x + 32)) || (shotOffset == -1 && o07_Player.x > (x - 32)) || distance_to_object(o07_Player) > 128))
        shotCount = shotCountMax;
}
else
{
    if (instance_exists(o07_Player))
    {
        with (o07__Game)
            scrSfx(soundEnemyShot, 40, false, false);
        
        var obj = instance_create(x + (8 * shotOffset), y, o07__EnemyShot);
        obj.direction = point_direction(obj.x, obj.y, o07_Player.x, o07_Player.y);
        obj.speed = 1;
    }
    
    shotCount = shotCountMax;
}
