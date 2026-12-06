if (!instance_exists(oPlayer))
    exit;

if (t++ >= 180)
{
    t = 0;
    
    if (scrOnScreenEx(8))
    {
        with (o16_Mas)
            scrSfx(soundTurretShot, 40);
        
        var aDir = point_direction(x + 8, y + 8, oPlayer.x + 8, oPlayer.y + 8);
        
        if (aDir < 90)
            aDir = 345;
        
        aDir = round(aDir / 10) * 10;
        aDir = clamp(aDir, 200, 340);
        
        for (var i = -1; i < 2; i++)
        {
            var aDir2 = aDir + (20 * i);
            var xx = x + 8 + lengthdir_x(6, aDir2);
            var yy = y + 8 + lengthdir_y(6, aDir2);
            var bullet = instance_create(xx, yy, o16_Bullet01);
            bullet.direction = aDir2;
            bullet.speed = 1;
            bullet.sprite_index = s16_Bullet02;
            bullet.image_speed = 0.2;
        }
    }
}

if (tImg++ >= 30)
{
    tImg = 0;
    
    if (oPlayer.x < ((x + 8) - 24))
        image_index = 0;
    else if (oPlayer.x > (x + 8 + 23))
        image_index = 2;
    else
        image_index = 1;
}
