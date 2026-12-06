if (scr07_CheckEnemyFreeze(true, true, false))
{
    if (o07__Game.state != UnknownEnum.Value_0)
    {
        moveCount = 50;
        shotCount = 10;
        image_index = 4;
    }
    
    exit;
}

event_inherited();

if (moveCount <= 20 || moveCount > 200)
{
    weakSpot = 0;
    image_index = 0;
}
else
{
    weakSpot = 4;
    image_index = min(image_index + 0.5, 4);
}

var _burstCount = 10;

if (instance_exists(o07_Player))
{
    if (moveCount > 0 && (point_distance(x, y, o07_Player.x, o07_Player.y) < 200 || moveCount <= 20))
        moveCount -= 1;
    
    if (moveCount == 0)
    {
        if (shotCount == _burstCount && scrOnScreenEx(32))
        {
            with (o07__Game)
                scrSfx(soundEnemyShotSpray, 40);
        }
        
        scrCreateBullet(o07__EnemyShot, x, y, lookDir, -1, -1, 1);
        
        if (shotCount > 0)
        {
            moveCount = 20;
            
            if ((shotCount % 2) == 0)
                lookDir -= clamp(angle_difference(lookDir, point_direction(x, y, o07_Player.x, o07_Player.y)), -20, 20);
            
            shotCount--;
        }
        else
        {
            moveCount = 300;
            shotCount = _burstCount;
        }
    }
    else if (moveCount > 20)
    {
        lookDir = point_direction(x, y, o07_Player.x, o07_Player.y);
    }
}

enum UnknownEnum
{
    Value_0
}
