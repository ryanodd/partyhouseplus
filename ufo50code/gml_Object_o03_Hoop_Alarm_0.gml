if (!charge)
{
    charge = true;
    t = 0;
    alarm[0] = 20;
}
else if (goalNum < 3)
{
    charge = false;
    t = 0;
    
    if (verify(o03_BasketBall))
    {
        with (o03_Mas)
            scrSfx(soundHoopShot, 60);
        
        sflash = true;
        var bdir = point_direction(x + 15, y + 15, o03_BasketBall.x + 8, o03_BasketBall.y + 8);
        bdir = round(bdir / 10) * 10;
        var myBullet = instance_create(x + 15, y + 15, o03_HoopBullet);
        myBullet.direction = bdir;
        myBullet.speed = 1.5;
    }
    
    alarm[0] = 220;
}
