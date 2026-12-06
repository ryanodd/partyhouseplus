image_index = 1;
tAnim = 10;

if (instance_exists(oPlayer))
{
    scrCreateBullet(o17__EnemyShot, x - 16, y + 16, -1, oPlayer.x, oPlayer.y, 2);
    
    if (canShoot)
        alarm[0] = 60;
}
