if (!init)
{
    for (var i = 0; i < wCount; i++)
    {
        var xi = round(xx + lengthdir_x(wid, spacing * i));
        var yi = round(yy + lengthdir_y(wid, spacing * i));
        wagon[i] = instance_create(xi, yi, wagonType);
        
        if (state == 0)
        {
            wagon[i].life = 1;
            wagon[i].image_index = 0;
        }
        else
        {
            wagon[i].life = -1;
            wagon[i].image_index = 1;
        }
        
        wagon[i].dad = id;
    }
    
    init = true;
}

dir = scrWrap(dir + rspeed, 360);

if (phase == 1)
{
    var _wagonTot = instance_number(wagonType);
    rspeed = -(1.2 / max(1, _wagonTot * 0.5));
    
    if (dCount < wCount)
    {
        for (var i = 0; i < wCount; i++)
        {
            if (verify(wagon[i]))
            {
                wagon[i].x = round(xx + lengthdir_x(wid, dir + (spacing * i)));
                wagon[i].y = round(yy + lengthdir_y(wid, dir + (spacing * i)));
            }
        }
        
        if (t++ >= 120)
        {
            t = 0;
            var rnum = scrIRandomRange(0, wCount - 1);
            
            while (!instance_exists(wagon[rnum]))
                rnum = scrIRandomRange(0, wCount - 1);
            
            wagon[rnum].aTrig = true;
        }
    }
    else
    {
        if (state == 1)
        {
            with (o03_Mas)
                ufoFuelUse = false;
            
            with (o03_Ufo)
                fuelUse = false;
        }
        
        t = 0;
        phase = 2;
    }
}
else if (phase == 2)
{
    if (rspeed < 0)
    {
        rspeed += 0.0075;
    }
    else
    {
        rspeed = 0;
        phase = 3;
    }
}
else if (phase == 3)
{
    image_index = 1;
    
    if (yspeed < 4)
        yspeed += 0.1;
    else
        yspeed = 4;
    
    var ground = instance_position(x + 16, y + 32 + yspeed, oBlockPar);
    
    if (!verify(ground))
    {
        y += yspeed;
    }
    else
    {
        if (firstLand)
        {
            with (o03_Mas)
                scrSfx(soundBigThud, 80);
            
            firstLand = false;
            set_yview(-2);
            
            with (o03_Mas)
                screenshake = 5;
        }
        
        y = ground.y - 32;
        
        if (yspeed > 1)
        {
            yspeed = -(yspeed * 0.5);
        }
        else
        {
            yspeed = 0;
            
            if (state == 1)
                phase = 4;
            else
                phase = 5;
        }
    }
}
else if (phase == 4)
{
    if (t++ >= 120)
    {
        t = 0;
        instance_create(x, y, o03_LevelEnd);
        phase = 5;
    }
}
