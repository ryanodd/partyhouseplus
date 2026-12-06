if (state == 0)
{
    if (t++ >= 120)
    {
        t = 0;
        scrSfx(sfx_toss00, 50, false, false);
        var b = instance_create(x + lengthdir_x(12 * face, 0), y, o40__Projectile);
        b.type = 1;
        b.sprite_index = s40_pAxe;
        b.image_speed = 0.2;
        b.speed = 2.5 * face;
        b.face = face;
        b.dad = id;
        image_index = 1;
        state = 1;
    }
}
