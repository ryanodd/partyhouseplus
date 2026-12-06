if (instance_exists(oPlayer))
{
    scrCreateBullet(o17__EnemyShot, x, y, -1, oPlayer.x, oPlayer.y, 2);
    
    if (canShoot)
        alarm[0] = 120;
}
