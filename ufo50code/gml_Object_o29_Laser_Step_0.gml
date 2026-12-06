var _xv = camera_get_view_x(view_get_camera(0));
var _onScreen;

if (x <= (_xv - 64) || x >= (_xv + 384 + 64))
    _onScreen = false;
else
    _onScreen = true;

visible = _onScreen;

if (!_onScreen)
    exit;

if (cooldown)
    cooldown--;

var aimDirection, startX;

if (image_index == 0)
{
    aimDirection = 1;
    startX = x + 24;
}
else
{
    aimDirection = -1;
    startX = x - 8;
}

var blocked = false;

if (instance_place(x + (aimDirection * 16), y, oJPlat___Wall))
    blocked = true;

if (instance_place(x + (aimDirection * 16), y - 4, o29_PlayerTurnToStone))
    blocked = true;

if (!blocked && !cooldown)
{
    var i = startX;
    
    while (true)
    {
        if (collision_rectangle(i - 1, y + 7, i + 1, y + 8, oJPlat___Wall, 0, 1))
            break;
        
        if (collision_rectangle(i - 1, y + 7, i + 1, y + 8, o29_PlayerTurnToStone, 0, 1))
            break;
        
        if (collision_rectangle(i - 1, y + 7, i + 1, y + 8, o29_Elevator, 0, 1))
            break;
        
        var target = collision_rectangle(i - 1, y + 7, i + 1, y + 9, oJPlat_PatrollerNS, 0, 1);
        
        if (target == -4)
            target = collision_rectangle(i - 2, y + 7, i + 2, y + 9, oJTopDown__Object, 0, 1);
        
        if (target == -4)
            target = collision_rectangle(i - 2, y + 7, i + 2, y + 9, o29_EnemyFlyer, 0, 1);
        
        if (target == -4)
            target = collision_rectangle(i - 2, y + 7, i + 2, y + 9, o29_Player, 0, 1);
        
        if (target == -4)
            target = collision_rectangle(i - 2, y + 7, i + 2, y + 9, o29_Torpedo, 0, 1);
        
        if (target != -4)
        {
            if (!instance_exists(o29_LaserShot))
            {
                if (target.object_index == o29_Player)
                    target.laserTargeted = true;
                
                cooldown = 32;
                scrFX(s29_LaserBurst, 1, x + 8 + (16 * aimDirection), y + 8);
                
                if (target.object_index != o29_EnemyRoller)
                    scrFFrame(12);
                
                var shot = instance_create(x + 8, y + 8, o29_LaserShot);
                
                if (shot != -4)
                {
                    with (o29_Game)
                        scrSfx(soundLaser, 45);
                    
                    shot.origin = id;
                    shot.speed = 12;
                    
                    if (aimDirection == 1)
                        shot.direction = 0;
                    else
                        shot.direction = 180;
                }
            }
        }
        
        i += (aimDirection * 8);
        
        if (i < _xv || i > (_xv + 384))
            break;
    }
}
