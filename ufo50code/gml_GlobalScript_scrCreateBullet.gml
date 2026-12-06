function scrCreateBullet(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    bullet = instance_create_depth(arg1, arg2, 0, arg0);
    bullet.speed = arg6;
    
    if (arg3 < 0)
    {
        bullet.tx = arg4;
        bullet.ty = arg5;
        
        with (bullet)
            move_towards_point(tx, ty, speed);
    }
    else
    {
        bullet.direction = arg3;
    }
    
    return bullet;
}
