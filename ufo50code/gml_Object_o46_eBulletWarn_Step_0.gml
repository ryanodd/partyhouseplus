if (t-- <= 0)
{
    var bullet = instance_create(x, y, o46_eBullet3);
    bullet.direction = dir;
    bullet.speed = spd;
    bullet.sprite_index = s46_eBulletRevenger;
    bullet.image_speed = 1/3;
    instance_destroy();
}
