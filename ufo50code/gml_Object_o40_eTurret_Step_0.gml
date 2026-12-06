if (t++ == 100)
{
    t = 0;
    scrSfx(sfx_shot00, 50, false, false);
    var bul = instance_create(x + 18, y + 8, o40__Projectile);
    bul.type = 0;
    bul.sprite_index = s40_Bullet;
    bul.speed = 2;
}
