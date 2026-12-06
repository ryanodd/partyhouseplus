function scr13_Fire(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    var xx = arg0;
    var yy = arg1;
    var ang = arg2;
    var spd = arg3;
    var ex = arg4;
    var stop = arg5;
    var black = arg6;
    
    with (o13_Game)
        scrSfx(soundGunShot, 80);
    
    fireTimer = FIRING_TIME;
    disableMovement = true;
    scrFX(s13_GunFire, 1/3, xx, yy);
    var bullet = instance_create(xx, yy, o13_Bullet);
    bullet.spriteAngle = ang;
    
    if ((ang % 90) != 0)
    {
        bullet.image_index = 1;
        bullet.spriteAngle -= 45;
    }
    
    bullet.direction = ang;
    bullet.speed = spd;
    bullet.owner = id;
    bullet.explosive = ex;
    bullet.stopTime = stop;
    bullet.blackScreen = black;
    scr13_FreezeFrame(2, bullet, false);
    bullets--;
    
    if (bullets <= 0)
        loaded = false;
}
