if (instance_exists(oPlayer))
{
    if (instance_number(o17__EnemyShot) < 24)
        scrCreateBullet(o17__EnemyShot, x, y, -1, oPlayer.x, oPlayer.y, 2);
    
    if (canShoot)
        alarm[0] = 100;
}
