if (t++ >= 150)
{
    with (o03_Mas)
        scrSfx(soundAnemoneShot, 30);
    
    var bul = instance_create(x - 3, y - 8, o03_eBullet4);
    bul.face = -1;
    bul = instance_create(x + 3, y - 8, o03_eBullet4);
    bul.face = 1;
    
    if (step == 0)
    {
        t = 120;
        step = 1;
    }
    else
    {
        t = 0;
        step = 0;
    }
}

if (verify(oPlayer))
{
    if (oPlayer.x < x)
        face = -1;
    else
        face = 1;
}

if (tAnim-- <= 0)
{
    if (image_index == 0)
    {
        tAnim = 10;
        image_index = 1;
    }
    else
    {
        tAnim = scrChoose(10, 30, 50);
        image_index = 0;
    }
}
