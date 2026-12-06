if (activeState == STATE_INACTIVE)
    exit;

if (scrOnScreenEx(-8))
    invincible = 0;
else
    invincible = 2;

if (state == 0)
{
    if (t++ >= 120)
    {
        t = 0;
        
        if (instance_exists(oPlayer) && instance_number(o24_eFlameshot) < 6 && scrOnScreenEx(-8))
        {
            bdir = point_direction(x, y + 4, oPlayer.x, oPlayer.y + 16);
            bdir = round(bdir / 30) * 30;
            image_index = 1;
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t-- <= 0)
    {
        if (step == 0)
        {
            with (o24_Mas)
                scrSfx(soundSnipShot, 50, false, false);
        }
        
        var bul = instance_create(x, y + 4, o24_eFlameshot);
        bul.direction = bdir + (scrIRandomRange(-6, 6) * 5);
        bul.visible = true;
        step++;
        
        if (step < 3)
        {
            t = 15;
        }
        else
        {
            t = 0;
            step = 0;
            state = 2;
        }
    }
}
else if (state == 2)
{
    if (t++ >= 60)
    {
        t = scrChoose(0, 20, 40);
        image_index = 0;
        state = 0;
    }
}
