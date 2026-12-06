if (instance_exists(oPlayer) && instance_exists(o17_BigFly))
{
    var obj = instance_create(x, y, o17__EnemyShot);
    obj.direction = point_direction(o17_BigFly.x, o17_BigFly.y, x, y);
    obj.speed = 3;
    
    if (canShoot)
        alarm[0] = 120;
}
