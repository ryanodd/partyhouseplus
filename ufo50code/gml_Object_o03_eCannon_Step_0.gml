if (t++ == 120)
{
    t = 0;
    var bul;
    
    if (face == 1)
    {
        bul = instance_create(x + 24, y + 8, o03_eBullet);
        bul.direction = 0;
    }
    else
    {
        bul = instance_create(x - 8, y + 8, o03_eBullet);
        bul.direction = 180;
    }
    
    bul.sprite_index = s03_eBullet7;
    bul.speed = 1;
}
