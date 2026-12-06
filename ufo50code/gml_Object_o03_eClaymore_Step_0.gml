sine = scrWrap(sine + 5, 360);
y += (dsin(sine) * 0.2);

if (tFlick++ == 120)
    tFlick = 0;

if (state == 0)
{
    if (verify(oPlayer))
    {
        if (point_distance(x + 8, y + 8, oPlayer.x, oPlayer.y) < 32)
        {
            with (o03_Mas)
                scrSfx(soundClaymoreWarn, 40, false, false);
            
            image_speed = 0.25;
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        for (var i = 0; i < 6; i++)
        {
            var bDir = 30 + (60 * i);
            var _x = x + 8 + lengthdir_x(4, bDir);
            var _y = y + 8 + lengthdir_y(4, bDir);
            var bullet = instance_create(_x, _y, o03_eBullet6);
            bullet.direction = bDir;
            bullet.speed = 0.5;
        }
        
        life = 1;
        scrUFOeDamageA(false);
    }
}
