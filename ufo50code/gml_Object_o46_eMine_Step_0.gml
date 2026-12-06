event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

sine += 2;

if (sine >= 360)
    sine -= 360;

y += (dsin(sine) * 0.1);

if (state == 0)
{
    var pp = scr46_ClosestPlayer(x, y);
    
    if (verify(pp))
    {
        if (point_distance(x, y, pp.x, pp.y) < 96)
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
        
        scr46_FxPuff(x, y, 1);
        
        for (var i = 0; i < 8; i++)
        {
            var bullet = instance_create(x + lengthdir_x(6, i * 45), y + lengthdir_y(6, i * 45), o46_eBullet3);
            bullet.direction = i * 45;
            bullet.speed = 0.25;
            bullet.t = 240;
        }
        
        instance_destroy();
    }
}
