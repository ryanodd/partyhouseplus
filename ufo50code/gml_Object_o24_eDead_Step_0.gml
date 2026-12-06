if (type == 0)
{
    var fx = instance_create(x, y, o24_FxFire);
    destroy = true;
}
else if (type == 1)
{
    if (state == 0)
    {
        if (s > 0)
        {
            s -= 0.3;
            scrMovX(s * dir);
        }
        else
        {
            with (o24_Mas)
                scrSfx(soundDeathType1[scrIRandomRange(0, 2)], 40, false, false);
            
            flash = 2;
            state = 1;
        }
    }
    else if (state == 1)
    {
        if (t-- <= 0)
        {
            t = 1;
            var fx = instance_create(x + (xF[step] * dir), y + yF[step], o24_FxFire);
            fx.dir = dir;
            
            if (step++ >= 3)
                destroy = true;
        }
    }
}
else if (type == 2)
{
    if (t-- <= 0)
    {
        t = 1;
        
        if (step < 4)
            var fx = instance_create(x + xF[step], y + yF[step], o24_FxFire);
        
        step++;
        
        if ((step % 3) == 0)
        {
            node--;
            var fx = instance_create(xNode[node], yNode[node], o24_FxFire);
        }
        
        if (node <= 0)
        {
            x = xNode[0];
            y = yNode[0];
            destroy = true;
        }
    }
}
else if (type == 3)
{
    if (ysp != 0)
        y += ysp;
    
    t--;
    
    if ((t % 5) == 0)
        var fx = instance_create(x + scrIRandomRange(-16, 16), y + scrIRandomRange(-16, 16), o24_FxFire);
    
    if (t <= 0)
        destroy = true;
}
else if (type == 4)
{
    if (state == 0)
    {
        ysp += 0.25;
        xx += xsp;
        yy += ysp;
        x = floor(xx);
        y = floor(yy);
        t++;
        
        if ((t % 6) == 0)
        {
            rot -= (90 * sign(xsp));
            rot = scrWrap(rot, 360);
        }
        
        if (t >= 45)
        {
            with (o24_Mas)
                scrSfx(soundDeathType4[scrIRandomRange(0, 2)], 40, false, false);
            
            t = 0;
            state = 1;
        }
    }
    else if (state == 1)
    {
        var fxdir = 45 * t;
        var _x = x + lengthdir_x(20, fxdir);
        var _y = y + lengthdir_y(20, fxdir);
        var fx = scrFX(s24_FxFire, 1/3, _x, _y);
        
        if (t++ >= 7)
            destroy = true;
    }
}
else if (type == 5)
{
    if (state == 0)
    {
        xx += -face;
        xx = clamp(xx, camera_get_view_x(view_get_camera(0)) + 32, (camera_get_view_x(view_get_camera(0)) + 384) - 32);
        x = floor(xx);
        ysp = min(ysp + 0.25, 4);
        var _jumpState = scrMovGrav(ysp);
        
        if (_jumpState > 0)
        {
            if (!shakeTrig)
            {
                with (o24_Mas)
                {
                    scrSfx(soundDeathType5, 80);
                    tScreenShake = 10;
                }
                
                shakeTrig = true;
            }
            
            image_index = 1;
            
            if (ysp > 2)
                ysp = -ysp * 0.6;
            else
                state = 1;
        }
    }
    else if (state == 1)
    {
        if (t++ >= 60)
        {
            with (o24_Mas)
                scrSfx(soundDeathType1[scrIRandomRange(0, 2)], 80);
            
            repeat (12)
                instance_create(x + scrIRandomRange(-64, 64), y + scrIRandomRange(-64, 64), o24_FxFire);
            
            destroy = true;
        }
    }
}
else if (type == 6)
{
    t++;
    
    if ((t % 18) == 0)
    {
        if (image_index < 2)
            image_index++;
    }
    
    if (t >= 90)
        destroy = true;
}
else if (type == 7)
{
    if (state == 0)
    {
        if (t++ >= 60)
        {
            t = 0;
            step++;
            image_index = step;
            
            if (step >= 4)
                state++;
        }
    }
}

if (destroy)
{
    if (eId == UnknownEnum.Value_5)
    {
        muteBGM();
        
        with (o24_Mas)
        {
            currZone = UnknownEnum.Value_1;
            tBgmStart = 30;
        }
    }
    
    var scoreInterval = 5000;
    
    if ((global.g24_score - (global.g24_scoreDrop * scoreInterval)) >= scoreInterval)
    {
        global.g24_scoreDrop++;
        var itemDropType = (eId + global.g24_deaths + global.g24_scoreDrop) % 7;
        var n = 1;
        
        if (itemDropType == 4)
            n = 3;
        
        repeat (n)
        {
            var item = instance_create(x, y, o24_Item);
            
            with (item)
            {
                while (place_meeting(x, y, oBlockPar))
                    y--;
                
                yy = y;
            }
            
            switch (itemDropType)
            {
                case 0:
                    item.type = "SCORE";
                    item.num = 4;
                    item.canCollect = false;
                    item.state = 20;
                    break;
                
                case 1:
                    item.type = "TIME";
                    item.canCollect = false;
                    item.state = 20;
                    break;
                
                case 2:
                    item.type = "BELL";
                    item.canCollect = false;
                    item.state = 20;
                    break;
                
                case 3:
                    item.type = "EGG";
                    item.canCollect = false;
                    break;
                
                case 4:
                    item.type = "FROG";
                    break;
                
                case 5:
                    item.type = "TALISMAN";
                    item.canCollect = false;
                    item.state = 20;
                    break;
                
                case 6:
                    item.type = "LOTUS";
                    item.canCollect = false;
                    item.state = 20;
                    break;
            }
        }
    }
    else if (scrIRandomRange(0, 99) < itemChance)
    {
        var _item = instance_create(x, y, o24_Item);
        
        with (_item)
        {
            type = "SCORE";
            canCollect = false;
            num = other.itemValue;
            
            if (global.g24_deaths >= 4)
            {
                if (num < 3)
                    num++;
            }
            
            while (place_meeting(x, y, oBlockPar))
                y--;
            
            yy = y;
            state = 20;
        }
    }
    
    if (specialBonusItem == 1)
    {
        for (var i = 0; i < 12; i++)
        {
            var _x = 3072 + (32 * i) + 8;
            var _frog = instance_create(_x, 3504, o24_Item);
            _frog.type = "FROG";
        }
    }
    
    instance_destroy();
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_5 = 5
}
