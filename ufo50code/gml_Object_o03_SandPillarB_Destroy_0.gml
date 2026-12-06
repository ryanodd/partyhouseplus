event_inherited();

if (!gotHit)
    exit;

for (var i = 0; i < 6; i++)
{
    if (i == 1 || i == 4)
        i++;
    
    var bDir = 30 + (60 * i);
    var _x = x + 8 + lengthdir_x(4, bDir);
    var _y = y + 8 + lengthdir_y(4, bDir);
    var bullet = instance_create(_x, _y, o03_eBullet6);
    bullet.direction = bDir;
    bullet.speed = 0.5;
}
