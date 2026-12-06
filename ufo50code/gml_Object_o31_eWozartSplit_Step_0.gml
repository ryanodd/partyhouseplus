var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
depth = -((y + 64) - _yview);

if (state == 100)
{
    if (t++ >= 60)
    {
        t = 0;
        xp = xx;
        yp = yy;
        xt = _xview + xi[num][2];
        yt = _yview + yi[num][2];
        invincible = 0;
        state = 10;
    }
}

if (state == 0)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (sync == 0)
        {
            while (state == statep)
                state = scrChoose(10, 10, 10, 20, 20, 30, 30, 50, 60);
        }
        else
        {
            state = syncState;
        }
        
        statep = state;
        
        if (state == 10)
        {
            while (n == np)
                n = scrIRandomRange(0, 5);
            
            np = n;
            xp = xx;
            yp = yy;
            xt = _xview + xi[num][n];
            yt = _yview + yi[num][n];
        }
        else if (state == 20)
        {
            imgA = 2;
        }
        else if (state == 30)
        {
            imgA = 6;
        }
        else if (state == 50)
        {
            if (sync == 0)
            {
                t = 20;
                
                with (otherHalf)
                {
                    sync = 1;
                    syncState = 50;
                }
                
                sync = 2;
            }
        }
        else if (state == 60)
        {
            if (sync == 0)
            {
                t = 20;
                
                with (otherHalf)
                {
                    sync = 1;
                    syncState = 60;
                }
                
                sync = 2;
            }
        }
    }
}
else if (state == 10)
{
    t++;
    xx = scr31_Ease(t, xp, xt - xp, 90);
    yy = scr31_Ease(t, yp, yt - yp, 90);
    
    if (t >= 90)
    {
        t = scrChoose(0, 20, 40);
        state = 0;
    }
}
else if (state == 20)
{
    t = ++t % 30;
    
    if (t == 0)
    {
        with (o31_Mas)
            scrSfx(soundWozartShoot, 50, false, false);
        
        for (var i = 0; i < 5; i++)
        {
            var bdir = 270 + (20 * (i - 2));
            var xb = x + lengthdir_x(16, bdir);
            var yb = y + lengthdir_y(16, bdir);
            var bul = instance_create(xb, yb, o31_eBullet6);
            bul.direction = bdir;
        }
        
        state = 21;
    }
}
else if (state == 21)
{
    if (t++ == 30)
    {
        if (!doubleshot && scrIRandomRange(0, 2) == 2)
        {
            t = 0;
            doubleshot = true;
            state = 20;
        }
        else
        {
            doubleshot = false;
            t = scrChoose(0, 10, 20);
            imgA = 0;
            state = 0;
        }
    }
}
else if (state == 30)
{
    with (o31_Mas)
        scrSfx(soundWozartRaiseSpikes, 50, false, false);
    
    var spike = instance_number(o31_eSpiker);
    
    repeat (6)
    {
        with (instance_find(o31_eSpiker, scrIRandomRange(0, spike - 1)))
        {
            if (state == 0)
                state = 1;
        }
    }
    
    state = 31;
}
else if (state == 31)
{
    if (t++ == 60)
    {
        t = scrChoose(0, 10, 20);
        imgA = 0;
        state = 0;
    }
}
else if (state == 50)
{
    if (instance_exists(otherHalf))
    {
        if (otherHalf.state == 50)
        {
            with (o31_eWozartSplit)
                state = 51;
        }
    }
}
else if (state == 51)
{
    if (t++ >= 30)
    {
        imgA = 5;
        
        if (num == 0)
        {
            dir = 180;
            face = -1;
        }
        else
        {
            dir = 0;
        }
        
        spd = 0;
        state++;
    }
}
else if (state == 52)
{
    if (spd < 4)
        spd += 0.1;
    
    xx += lengthdir_x(spd, dir);
    
    if (xx < _xview || xx > (_xview + 384))
    {
        soundTrig = false;
        dir = scrWrap(dir + 180, 360);
        face *= -1;
        spd = 4;
        
        if (sync == 2)
            yy = _yview + 112;
        else
            yy = _yview + 160;
        
        sync = 0;
        state = 53;
    }
}
else if (state == 53)
{
    if (!soundTrig)
    {
        with (o31_Mas)
            scrSfx(soundWozartDash, 50, false, false);
        
        soundTrig = true;
    }
    
    if (spd < 5)
        spd += 0.05;
    
    xx += lengthdir_x(spd, dir);
    
    if ((dir == 0 && x > (_xview + 384)) || (dir == 180 && x < _xview))
    {
        yy = _yview + 64;
        xp = xx;
        yp = yy;
        
        if (num == 0)
            num = 1;
        else
            num = 0;
        
        while (n == np)
            n = scrIRandomRange(0, 5);
        
        np = n;
        xt = _xview + xi[num][n];
        yt = _yview + yi[num][n];
        imgA = 0;
        state = 10;
    }
}
else if (state == 60)
{
    if (instance_exists(otherHalf))
    {
        if (otherHalf.state == 60)
        {
            with (o31_eWozartSplit)
                state = 61;
        }
    }
}
else if (state == 61)
{
    if (t++ >= 30)
    {
        soundTrig = false;
        imgA = 4;
        var p = scr31_pFind(x, y, 0);
        
        if (p != -1)
            dir = point_direction(x, y, p.x, p.y - 8);
        else
            dir = point_direction(x, y, _xview + 192, _yview + 160);
        
        dir = scrQuantize(dir, 30);
        spd = -3;
        sync = 0;
        state = 62;
    }
}
else if (state == 62)
{
    if (!soundTrig && spd > 1.5)
    {
        with (o31_Mas)
            scrSfx(soundWozartDash, 50, false, false);
        
        soundTrig = true;
    }
    
    xx += lengthdir_x(spd, dir);
    yy += lengthdir_y(spd, dir);
    
    if (spd < 5)
    {
        spd += 0.2;
        spd = min(spd, 5);
    }
    
    if (yy > (_yview + 224 + 64))
    {
        xx = _xview + 192;
        yy = _yview - 64;
        xp = xx;
        yp = yy;
        
        while (n == np)
            n = scrIRandomRange(0, 5);
        
        np = n;
        xt = _xview + xi[num][n];
        yt = _yview + yi[num][n];
        imgA = 0;
        state = 10;
    }
}

sine = scrWrap(sine + 2, 360);
ys += (sin(degtorad(sine)) * 0.2);
x = round(xx);
y = floor(yy + ys);
imgB = (imgB + 0.05) % 2;

if (state < 50)
    image_index = imgA + floor(imgB);
else
    image_index = imgA;

if (life < 100)
{
    if (instance_exists(dad))
    {
        dad.life -= 100 - life;
        life = 100;
    }
}
