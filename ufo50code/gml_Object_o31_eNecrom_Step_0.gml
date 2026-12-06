var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
depth = -((y + 24) - _yview);

if (state == 0)
{
    if (_yview == 2240)
    {
        t = ++t % 30;
        
        if (t == 0)
        {
            image_index = 6;
            visible = true;
            var tnum = 0;
            var ttot = instance_number(o31_eTorch);
            
            for (var i = 0; i < ttot; i++)
            {
                var tid = instance_find(o31_eTorch, i);
                
                if (tid.y >= (_yview - 16) && tid.y <= (_yview + 216 + 16))
                {
                    torch[tnum] = tid;
                    torch[tnum].track = false;
                    tnum++;
                }
            }
            
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t == 0)
    {
        with (o31_Mas)
            scrSfx(soundNecromWarp, 50);
    }
    
    if (image_index == 6)
        image_index = 7;
    else
        image_index = 6;
    
    t = ++t % 30;
    
    if (t == 0)
    {
        image_index = 0;
        invincible = 1;
        dangerous = true;
        state = 2;
    }
}
else if (state == 2)
{
    t = ++t % 30;
    
    if (t == 0)
        state++;
}
else if (state == 3)
{
    t = ++t % 8;
    
    if (t == 0)
    {
        if ((step % 2) == 0)
        {
            with (o31_Mas)
                scrSfx(soundNecromTaunt, 60);
            
            image_index = 8;
        }
        else
        {
            image_index = 0;
        }
        
        step = ++step % 8;
        
        if (step == 0)
            state = 4;
    }
}
else if (state == 4)
{
    t = ++t % 60;
    
    if (t == 0)
    {
        invincible = 2;
        dangerous = false;
        image_index = 6;
        
        with (o31_eTorch)
        {
            image_index = 1;
            image_speed = 0.1;
        }
        
        state = 10;
    }
}
else if (state == 10)
{
    if (t == 0)
    {
        with (o31_Mas)
            scrSfx(soundNecromWarp, 50, false, false);
    }
    
    if (image_index == 6)
        image_index = 7;
    else
        image_index = 6;
    
    t = ++t % 20;
    
    if (t == 0)
    {
        while (pos == posp)
            pos = scrIRandomRange(1, 11);
        
        posp = pos;
        xp = x;
        yp = yy;
        var _dir = 90 - (pos * 30);
        x = _xview + 192 + lengthdir_x(72, _dir);
        yy = _yview + 108 + lengthdir_y(72, _dir);
        x = scrQuantize(x, 8);
        y = scrQuantize(yy, 8);
        state = 11;
    }
}
else if (state == 11)
{
    if (image_index == 6)
        image_index = 7;
    else
        image_index = 6;
    
    t = ++t % 20;
    
    if (t == 0)
        state = 12;
}
else if (state == 12)
{
    if (image_index == 6)
        image_index = 7;
    else
        image_index = 6;
    
    t = ++t % 20;
    
    if (t == 0)
    {
        var _nextMove = scrChoose(0, 1, 1, 1);
        
        if (_nextMove == 0)
        {
            while (pos == posp)
                pos = scrIRandomRange(1, 11);
            
            posp = pos;
            xp = x;
            yp = yy;
            var _dir = 90 - (pos * 30);
            x = _xview + 192 + lengthdir_x(72, _dir);
            yy = _yview + 108 + lengthdir_y(72, _dir);
            x = scrQuantize(x, 8);
            y = scrQuantize(yy, 8);
            state = 11;
        }
        else
        {
            invincible = 0;
            dangerous = true;
            
            if (pos == 11 || pos == 0 || pos == 1)
            {
                img = 0;
                face = 1;
            }
            else if (pos == 2 || pos == 3 || pos == 4)
            {
                img = 4;
                face = -1;
            }
            else if (pos == 5 || pos == 6 || pos == 7)
            {
                img = 2;
                face = 1;
            }
            else
            {
                img = 4;
                face = 1;
            }
            
            image_index = img;
            sine = scrChoose(90, 270);
            state = 20;
        }
    }
}
else if (state == 20)
{
    t = ++t % 8;
    
    if (t == 0)
    {
        img2 = ++img2 % 2;
        image_index = img + img2;
        step = ++step % 8;
        
        if (step == 0)
        {
            if (scrIRandom(1) == 0 || instance_number(o31_eHopper) > 3)
            {
                image_index = 6;
                dangerous = false;
                invincible = 2;
                ysin = 0;
                state = 10;
            }
            else
            {
                with (o31_Mas)
                    scrSfx(soundNecromEggSpawn, 50, false, false);
                
                for (var i = 0; i < 3; i++)
                {
                    orb[i] = instance_create(x, yy - 24, o31_eBullet9);
                    orb[i].rot = i * 90;
                    orb[i].depth = depth - 10;
                }
                
                rot = 0;
                dist = 0;
                state = 30;
            }
        }
    }
}
else if (state == 30)
{
    if (dist < 32)
        dist += 2;
    
    rot = scrWrap(rot + 5, 360);
    
    for (var i = 0; i < 3; i++)
    {
        if (instance_exists(orb[i]))
        {
            if (orb[i].lock)
            {
                var _rot = rot + (i * 120);
                orb[i].x = x + lengthdir_x(dist, _rot);
                orb[i].y = (yy - 24) + lengthdir_y(dist * 0.5, _rot);
            }
        }
    }
    
    t = ++t % 8;
    
    if (t == 0)
    {
        img2 = ++img2 % 2;
        image_index = img + img2;
        
        if (step < 15)
        {
            if (step > 5 && step < 9)
            {
                with (orb[step - 6])
                {
                    lock = false;
                    direction = point_direction(x, y, _xview + 192, _yview + 108);
                    direction = scrQuantize(direction, 20);
                    speed = scrChoose(1.4, 1.6, 1.8);
                }
            }
            
            step++;
        }
        else
        {
            step = 0;
            image_index = 6;
            dangerous = false;
            invincible = 2;
            ysin = 0;
            state = 10;
        }
    }
}

if (state >= 10)
{
    if (tTorch++ >= 180)
    {
        tTorch = scrChoose(0, 0, 30, 150);
        var tpos = scrIRandom(3);
        torch[tpos].t = 0;
        torch[tpos].state = 1;
    }
}

if (state >= 20)
{
    sine = scrWrap(sine + 5, 360);
    ysin += (dsin(sine) * 0.3);
}

y = yy + ysin;
