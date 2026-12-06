function scrCreateBulletRing(arg0, arg1, arg2, arg3, arg4, arg5)
{
    dir = arg3;
    bspace = floor(360 / arg4);
    
    for (var i = 0; i < arg4; i += 1)
    {
        tempdir = dir + (i * bspace);
        
        if (tempdir < 0)
            tempdir = 360 - tempdir;
        
        scrCreateBullet(arg0, arg1, arg2, tempdir, 0, 0, arg5);
    }
}
