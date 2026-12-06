if (instance_exists(oPlayer))
{
    scrCreateBulletRing(o17__EnemyShot, x, y, -1, 8, 2);
    
    if (canShoot)
        alarm[2] = 650;
}
