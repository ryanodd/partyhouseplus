function scrCreateBulletSpread(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    bullet = instance_create_depth(arg1, arg2, 0, arg0);
    bullet.speed = arg8;
    
    if (arg3 < 0)
    {
        bullet.tx = arg4;
        bullet.ty = arg5;
        
        with (bullet)
            move_towards_point(tx, ty, speed);
        
        dir = bullet.direction;
        
        for (var i = 1; i <= arg6; i += 1)
        {
            tempdir = dir + (i * arg7);
            
            if (tempdir < 0)
                tempdir = 360 - tempdir;
            
            scrCreateBullet(arg0, arg1, arg2, tempdir, 0, 0, arg8);
        }
        
        for (var i = 1; i <= arg6; i += 1)
        {
            tempdir = dir - (i * arg7);
            
            if (tempdir < 0)
                tempdir = 360 - tempdir;
            
            scrCreateBullet(arg0, arg1, arg2, tempdir, 0, 0, arg8);
        }
    }
    else
    {
        bullet.direction = arg3;
        
        for (var i = 1; i <= arg6; i += 1)
            scrCreateBullet(arg0, arg1, arg2, arg3 + (i * arg7), 0, 0, arg8);
        
        for (var i = 1; i <= arg6; i += 1)
            scrCreateBullet(arg0, arg1, arg2, arg3 - (i * arg7), 0, 0, arg8);
    }
}
