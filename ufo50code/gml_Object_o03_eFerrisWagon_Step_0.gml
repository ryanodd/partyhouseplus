if (phase == 0)
{
    if (aTrig == 1)
    {
        aTrig = 0;
        phase = 1;
    }
}
else if (phase == 1)
{
    if (t++ >= 90)
    {
        with (o03_Mas)
            scrSfx(soundFerris1Shot, 60);
        
        t = 0;
        sflash = true;
        
        for (var i = 0; i < 8; i++)
        {
            var bullet = instance_create(x, y + 4, o03_eBullet2);
            bullet.direction = i * 45;
            bullet.speed = 1;
        }
        
        phase = 0;
    }
}
