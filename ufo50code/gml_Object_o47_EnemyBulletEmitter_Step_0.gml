if (burstcount == 0)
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

if (instance_exists(stickto))
{
    if (!stickoffsetset)
    {
        stickoffsetset = 1;
        stickoffsetx = x - stickto.x;
        stickoffsety = y - stickto.y;
    }
    
    x = stickto.x + stickoffsetx;
    y = stickto.y + stickoffsety;
}
