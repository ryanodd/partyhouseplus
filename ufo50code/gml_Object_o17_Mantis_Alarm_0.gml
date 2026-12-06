if (instance_exists(oPlayer))
{
    if (x < 192)
    {
        scrSfx(sfx_slash10, 50);
        sprite_index = s17_MantisSwipe;
        image_xscale = 1;
        blinkSprite = s17_MantisSwipeDamage;
        var b = scrCreateBullet(o17_eHomingShot, x - 24, y, 180, -1, -1, 1);
        b.sprite_index = s17_eShotBlade;
        b.image_speed = 0.5;
        b.trail = false;
    }
    else
    {
        scrSfx(sfx_slash10, 50);
        sprite_index = s17_MantisSwipe;
        image_xscale = -1;
        blinkSprite = s17_MantisSwipeDamage;
        var b = scrCreateBullet(o17_eHomingShot, x + 24, y, 0, -1, -1, 1);
        b.sprite_index = s17_eShotBlade;
        b.image_speed = 0.5;
        b.trail = false;
    }
}

alarm[0] = 100;
