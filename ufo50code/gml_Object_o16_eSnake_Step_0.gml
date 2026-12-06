if (state == 99)
{
    if (global.g16_bossClear != UnknownEnum.Value_0)
    {
        instance_destroy();
        exit;
    }
    
    if (instance_exists(oPlayer) && oPlayer.x >= 1568 && camera_get_view_x(view_get_camera(0)) == 1536 && camera_get_view_y(view_get_camera(0)) == 0)
    {
        with (o16_Mas)
        {
            bgmCurr = 5;
            scrBGM(bgm16_boss);
        }
        
        wall1 = instance_create(1552, 96, o16_MechoE);
        wall1.trig = -1;
        wall2 = instance_create(1552, 112, o16_MechoE);
        wall2.trig = -1;
        t = -60;
        state = 0;
    }
}

if (state == 0)
{
    if (t++ == 60)
    {
        t = 0;
        
        while (hole == holep)
            hole = scrIRandomRange(0, 4);
        
        holep = hole;
        var eggc = instance_number(o16_eSnakeEgg);
        
        if (scrIRandomRange(0, 1 + eggc) == 0 && eggc < 2 && !first)
        {
            t = -30;
            
            repeat (2)
            {
                while (fhole == fholep)
                    fhole = scrIRandomRange(0, 4);
                
                fholep = fhole;
                var egg = instance_create(xx[fhole], yy[fhole], o16_eSnakeEgg);
                egg.depth = depth - 1;
            }
        }
        else
        {
            state = 50;
            first = false;
        }
    }
}
else if (state == 50)
{
    if (t++ == 40)
    {
        t = 0;
        x = xx[hole];
        y = yy[hole];
        state = 10;
    }
}
else if (state == 10)
{
    if (t++ == 20)
    {
        t = 0;
        image_index = 3;
        state = 20;
    }
}
else if (state == 20)
{
    if (t++ == 10)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            while (aim == aimp)
            {
                aim = point_direction(x + 8, y + 8, oPlayer.x, oPlayer.y);
                aim = round(aim / 15) * 15;
                aim += scrChoose(-30, -15, 0, 15, 30);
            }
            
            aimp = aim;
            var bul = instance_create(x + 8, y + 8, o16_Bullet03);
            bul.direction = aim;
            bul.speed = 1;
            bul.t = 150;
        }
        
        if (step++ == 6)
        {
            step = 0;
            image_index = 2;
            state = 21;
        }
    }
}
else if (state == 21)
{
    if (t++ == 120)
    {
        t = 0;
        y = -1000;
        state = 51;
    }
}
else if (state == 51)
{
    if (t++ == 40)
    {
        t = 0;
        state = 0;
    }
}

enum UnknownEnum
{
    Value_0
}
