if (instance_exists(oPlayer))
{
    scrSfx(sfx_laser03, 50);
    scrCreateBullet(o17_eHomingShot, x, y - 12, 90, -1, -1, 3);
}

alarm[1] = 100;
