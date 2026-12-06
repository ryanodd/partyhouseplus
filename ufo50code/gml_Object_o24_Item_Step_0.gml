if (!init)
{
    switch (type)
    {
        case "SCORE":
            sprite_index = s24_ItemScore;
            
            if (num == 4)
            {
                num = 0;
                cycle = true;
            }
            
            image_index = num;
            break;
        
        case "TIME":
            sprite_index = s24_ItemTimer;
            break;
        
        case "BELL":
            sprite_index = s24_ItemBell;
            image_speed = 0.2;
            break;
        
        case "LIFE":
            sprite_index = s24_ItemLife;
            image_speed = 0.05;
            state = 5;
            break;
        
        case "WEAPON":
            sprite_index = s24_ItemWeapon;
            image_index = num;
            depth -= 1;
            canCollect = false;
            state = 30;
            break;
        
        case "EGG":
            sprite_index = s24_ItemFamiliar;
            canCollect = false;
            break;
        
        case "FROG":
            sprite_index = s24_ItemFrog;
            image_index = 2;
            xsp = scrRandomRange(1, 2);
            ysp = scrRandomRange(-2, -4);
            timeOut = true;
            
            if (instance_exists(oPlayer))
            {
                if (oPlayer.x > x)
                    face = -1;
            }
            
            state = 25;
            break;
        
        case "TALISMAN":
            sprite_index = s24_ItemTalisman;
            break;
        
        case "LOTUS":
            sprite_index = s24_ItemLotus;
            break;
    }
    
    init = true;
}

if (state <= 1)
{
    if (state == 0)
    {
        ysp += 0.05;
        ysp = min(ysp, 2);
        var test = scrMovGrav(ysp);
        
        if (test == 2)
        {
            if (ysp > 0.7)
                ysp *= -0.6;
            else
                state++;
        }
    }
    
    if (cycle)
    {
        if (tt++ >= 7)
        {
            tt = 0;
            num++;
            
            if (num > 3)
                num = 0;
            
            image_index = num;
        }
    }
}
else if (state == 5)
{
    xsine += 0.6;
    xsine = scrWrap(xsine, 360);
    xx += dsin(xsine);
    ysine += 3;
    ysine = scrWrap(ysine, 360);
    yy += (dsin(ysine) * 0.4);
    yy -= 0.2;
    x = floor(xx);
    y = floor(yy);
    
    if (y < (camera_get_view_y(view_get_camera(0)) - 32))
    {
        with (o24_Mas)
            mute(soundItemBellLoop);
        
        instance_destroy();
    }
}
else if (state == 10)
{
    yy -= 0.1;
    y = ceil(yy);
    
    if (t++ >= 90)
        instance_destroy();
}
else if (state == 20)
{
    if (t++ >= 5)
    {
        t = 0;
        canCollect = true;
        timeOut = true;
        state = 0;
    }
}
else if (state == 25)
{
    scrMovX(xsp * face);
    ysp += 0.2;
    var ground = scrMovGrav(ysp);
    
    if (ground != 0)
    {
        image_index = 0;
        state = 26;
    }
}
else if (state == 26)
{
    if (step < 2)
    {
        if (tt++ >= 4)
        {
            if (scrOnScreenEx(0))
            {
                with (o24_Mas)
                    scrSfx(soundFrogItemJump, 45, false, false);
                
                scrFX(s24_FxSparkle, 0.25, x, y);
            }
            
            tt = scrIRandomRange(0, 3);
            step++;
            xsp = scrRandomRange(1, 2);
            ysp = scrRandomRange(-1.5, -4);
            image_index = 2;
            state = 25;
        }
    }
    else if (tt++ >= 10)
    {
        tt = 0;
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
        
        if (scrIRandomRange(0, 4) == 0)
        {
            if (scrOnScreenEx(0))
            {
                with (o24_Mas)
                    scrSfx(soundFrogItemJump, 45, false, false);
                
                scrFX(s24_FxSparkle, 0.25, x, y);
            }
            
            if (scrIRandomRange(0, 2) == 0)
                face *= -1;
            
            xsp = scrRandomRange(1, 2);
            ysp = scrRandomRange(-1.5, -4);
            image_index = 2;
            state = 25;
        }
    }
}
else if (state == 30)
{
}

if (type == "EGG")
{
    if (dist == -2)
        dist = 2;
    else if (dist == 2)
        dist = 0;
    
    if (step < 10)
    {
        if (tt++ >= 90)
        {
            tt = 0;
            step++;
            
            if (step == 1)
            {
                with (o24_Mas)
                    scrSfx(soundEggCrack, 45);
                
                image_index++;
                dist = -2;
            }
            else
            {
                with (o24_Mas)
                    scrSfx(soundEggHatch, 75);
                
                if (!instance_exists(o24_Familiar))
                {
                    instance_create(x, y - 8, o24_Familiar);
                }
                else
                {
                    var item = instance_create(x, y, o24_Item);
                    item.type = "SCORE";
                    item.num = 3;
                }
                
                ysp = -2;
                step = 10;
            }
        }
    }
    else
    {
        ysp += 0.1;
        yoff += ysp;
        xoff += 1;
        
        if (tt++ >= 60)
            instance_destroy();
    }
}

if (timeOut)
{
    if (t++ >= tMax)
        instance_destroy();
}
