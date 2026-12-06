if (instance_exists(oPlayer))
{
    scrCreateBullet(o17_eShotRing, x, y, ringDir, -1, -1, 1);
    
    if (canShoot)
        alarm[2] = 40;
}
