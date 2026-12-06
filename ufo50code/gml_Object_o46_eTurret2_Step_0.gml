event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

var pp = scr46_ClosestPlayer(x, y);

if (verify(pp))
{
    aim = point_direction(x, y, pp.x, pp.y);
    
    if (aim < 90)
        aim = 330;
    
    aim = round(aim / 30) * 30;
    aim = clamp(aim, 210, 330);
    
    if (aim == 210)
        image_index = 0;
    else if (aim == 240)
        image_index = 1;
    else if (aim == 270)
        image_index = 2;
    else if (aim == 300)
        image_index = 3;
    else
        image_index = 4;
}

if (t++ >= 120)
{
    t = 0;
    
    if (scrOnScreenEx(0))
    {
        var bullet = instance_create(x + lengthdir_x(12, aim), y + lengthdir_y(12, aim), o46_eBullet1);
        bullet.direction = aim;
        bullet.speed = 1;
        bullet.sprite_index = s46_eBulletSnipe;
        bullet.image_index = 4 - image_index;
    }
}
