function scr48_Shoot(arg0)
{
    var bullet = instance_create(x, y, o48_EnemyShot);
    
    if (arg0 == UP)
    {
        bullet.y -= 8;
        bullet.ySpeed = -2;
    }
    
    if (arg0 == DOWN)
    {
        bullet.y += 8;
        bullet.ySpeed = 2;
    }
    
    if (arg0 == LEFT)
    {
        bullet.x -= 8;
        bullet.xSpeed = -2;
    }
    
    if (arg0 == RIGHT)
    {
        bullet.x += 8;
        bullet.xSpeed = 2;
    }
    
    bullet.damage = damage;
    bullet.shootDistance = shootDistance;
    return true;
}
