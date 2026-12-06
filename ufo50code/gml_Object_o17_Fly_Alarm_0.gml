if (instance_exists(oPlayer))
{
    if (y < oPlayer.y && instance_number(o17__EnemyShot) < 8)
    {
        var b = scrCreateBullet(o17__EnemyShot, x, y + 4, -1, oPlayer.x, oPlayer.y, 2);
        b.direction = round(b.direction / 10) * 10;
    }
    
    if (canShoot)
        alarm[0] = 120;
}
