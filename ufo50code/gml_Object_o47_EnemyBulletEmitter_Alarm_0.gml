if (burstcount < burstamt && instance_exists(mom))
{
    var myBullet = instance_create(x, y, o47_eBullet);
    
    if (verify(myBullet))
    {
        myBullet.speed = shotsp;
        myBullet.direction = shotdir;
    }
    
    alarm[0] = burstint;
    burstcount += 1;
}
else
{
    instance_destroy();
}
