t++;

if (t == 115)
{
    image_index = 1;
}
else if (t >= 120)
{
    t = 0;
    image_index = 0;
}

if (instance_place(x, y, oPlayer))
{
    with (o03_Mas)
        scrSfx(soundCoinTimer, 65);
    
    with (o03_CoinSmall)
    {
        if (scrOnScreenEx(0))
        {
            screenTrig = 1;
            image_index = 0;
        }
    }
    
    instance_destroy();
}
