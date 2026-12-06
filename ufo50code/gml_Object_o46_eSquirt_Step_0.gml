event_inherited();

if (state < 0)
    exit;

if (photoed)
    exit;

if (t++ == 150)
{
    t = 0;
    
    for (var i = -1; i < 2; i++)
    {
        var bdir = 90 + (12 * i);
        var bul = instance_create((x + lengthdir_x(6, bdir)) - (8 * i), ((y + lengthdir_y(6, bdir)) - 6) + abs(i * 6), o46_eBullet1);
        bul.speed = 0.5;
        bul.direction = bdir;
        bul.sprite_index = s46_eBullet5;
        bul.image_index = 4;
    }
}
