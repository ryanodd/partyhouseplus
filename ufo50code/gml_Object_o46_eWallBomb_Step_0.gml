event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (state == 0)
{
    var pp = scr46_ClosestPlayer(x, y);
    
    if (verify(pp))
    {
        if (point_distance(x, y, pp.x, pp.y) < 48)
        {
            image_speed = 0.25;
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 45)
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundEnemyKamikaze, 45);
        
        scr46_FxPuff(x, y, 0);
        
        for (var i = -2; i < 3; i++)
        {
            var bdir = (90 * rotate) + (30 * i);
            var bullet = instance_create(x + lengthdir_x(8, bdir), y + lengthdir_y(8, bdir), o46_eBullet3);
            bullet.direction = bdir;
            bullet.speed = 0.5;
        }
        
        instance_destroy();
    }
}
