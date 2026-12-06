if (instance_exists(oPlayer))
{
    scrSfx(sfx_laser03, 50);
    scrCreateBulletSpread(o17_eHomingShot, x, y, 90, -1, -1, 1, 30, 3);
    
    if (canShoot)
        alarm[0] = 300;
}
