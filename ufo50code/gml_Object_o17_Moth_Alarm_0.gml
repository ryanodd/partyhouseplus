if (instance_exists(oPlayer))
{
    scrCreateBulletSpread(o17_eShotSpin, x, y + 5, -1, oPlayer.x, oPlayer.y, 1 + encounter, 12, 1);
    
    if (canShoot)
    {
        if (encounter == 0)
            alarm[0] = 200;
        else
            alarm[0] = 300;
    }
}
