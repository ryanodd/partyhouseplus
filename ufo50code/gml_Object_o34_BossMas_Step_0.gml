if (state == 10)
{
    with (o34_Mas)
    {
        if (!scroll)
            exit;
    }
    
    if (tPlat++ == 96)
    {
        tPlat = 0;
        
        if (scrIRandomRange(0, platRand) != 0 || noPlat == true)
        {
            noPlat = false;
            platRand--;
            platType = scrIRandomRange(0, 3);
            
            while (platType == platTypePrev || platType == (platTypePrev + 1))
                platType = scrIRandomRange(0, 3);
            
            platTypePrev = platType;
            platX = camera_get_view_x(view_get_camera(0)) + 224;
            var plat = instance_create(platX, 192, o34_BossPlat);
            plat.type = platType;
        }
        else
        {
            noPlat = true;
            platRand = 6;
        }
    }
}
else if (state == 20)
{
    if (ysp < 2)
        ysp += 0.005;
    
    yEye += ysp;
}
