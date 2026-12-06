if (aTrig)
{
    if (t++ >= 45)
    {
        with (o03_Mas)
            scrSfx(soundFerris2Shot, 60);
        
        t = 0;
        aTrig = false;
        var sDir = scrIRandomRange(0, 359);
        
        if (instance_exists(oPlayer))
            sDir = point_direction(x, y, oPlayer.x, oPlayer.y);
        
        sDir = round(sDir / 15) * 15;
        var bul = instance_create(x + lengthdir_x(8, sDir), y + lengthdir_y(8, sDir), o03_eBullet);
        bul.direction = sDir;
        bul.sprite_index = s03_eBullet6;
        bul.speed = 1;
        bul.image_speed = 1/3;
    }
}
