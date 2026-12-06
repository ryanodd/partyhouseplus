event_inherited();

if (!active)
    exit;

if (!verify(o38_Ibell))
    exit;

if (state < 0)
    exit;

if (moveTimer > 0)
{
    moveTimer -= 1;
}
else
{
    if (x < o38_Ibell.x)
        face = 1;
    else
        face = -1;
    
    xx += face;
    
    if (y < (o38_Ibell.y + 2))
        yy++;
    else if (y > (o38_Ibell.y + 2))
        yy--;
    
    x = round(xx);
    y = round(yy);
    moveTimer = moveTimerMax;
}

if (shootTimer > 0)
{
    shootTimer -= 1;
}
else
{
    var canShoot = true;
    
    if (shootCount == 3 && point_distance(x, y, o38_Ibell.x, o38_Ibell.y) > 128)
        canShoot = false;
    
    if (!scrOnScreenEx(0))
        canShoot = false;
    
    if (canShoot && shootCount > 0)
    {
        var _x = x + (14 * face);
        var _y = y - 2;
        
        if (shootTimer_b > 0)
        {
            shootTimer_b -= 1;
        }
        else if (!place_meeting(_x, _y, oBlockPar))
        {
            with (o38_Mas)
                scrSfx(soundHunterShoot, 50);
            
            var _dir = 90 - (90 * face);
            _dir += (scrIRandomRange(-3, 3) * 5);
            scrFX(s38_WhiteBall, 0.5, _x, _y);
            var bul = instance_create(_x, _y, o38_Bullet01);
            bul.speed = 2;
            bul.direction = _dir;
            bul.sprite_index = s38_Bullet03;
            bul.image_speed = 0.5;
            shootTimer_b = shootTimerMax_b;
            shootCount -= 1;
        }
    }
    
    if (shootCount == 0)
    {
        shootCount = shootCountMax;
        shootTimer = shootTimerMax;
        shootTimer_b = 0;
    }
}

var _xClamp = 128;
x = clamp(x, camera_get_view_x(view_get_camera(0)) - _xClamp, camera_get_view_x(view_get_camera(0)) + 384 + _xClamp);
