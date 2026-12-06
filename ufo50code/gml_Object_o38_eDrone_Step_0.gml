event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t++ == 90)
    {
        t = 0;
        rot = scrIRandom(35) * 10;
        xAim = xc + lengthdir_x(24, rot);
        yAim = yc + lengthdir_y(24, rot);
    }
    
    if (xAim < x)
    {
        if (xsp > -0.2)
            xsp -= acc;
    }
    else if (xsp < 0.2)
    {
        xsp += acc;
    }
    
    if (yAim < y)
    {
        if (ysp > -0.2)
            ysp -= acc;
    }
    else if (ysp < 0.2)
    {
        ysp += acc;
    }
    
    if (instance_exists(o38_Ufo))
    {
        if (point_distance(x, y, o38_Ufo.x, o38_Ufo.y) < 96)
        {
            rot = round(point_direction(o38_Ufo.x, o38_Ufo.y, x, y) / 10) * 10;
            xAim = x + lengthdir_x(dist, rot);
            yAim = y + lengthdir_y(dist, rot);
            t = 240;
            tDly = 40;
            attNext = scrChoose(1, 2);
            state = 1;
        }
    }
}

if (state == 1)
{
    sine += 2;
    
    if (sine > 360)
        sine -= 360;
    
    dist += (sin(degtorad(sine)) * 0.3);
    rot += rDir;
    rot = scrWrap(rot, 360);
    
    if (tDly > 0)
    {
        tDly--;
    }
    else if (verify(oPlayer))
    {
        xAim = oPlayer.x + lengthdir_x(dist, rot);
        yAim = oPlayer.y + lengthdir_y(dist, rot);
    }
    
    if (xAim < x)
    {
        if (xsp > -spdMax)
            xsp -= acc;
    }
    else if (xsp < spdMax)
    {
        xsp += acc;
    }
    
    if (yAim < y)
    {
        if (ysp > -spdMax)
            ysp -= acc;
    }
    else if (ysp < spdMax)
    {
        ysp += acc;
    }
    
    if (t > 240 || attState == 2)
    {
        if (abs(xsp) > 0.1)
            xsp *= 0.9;
        else
            xsp = 0;
        
        if (abs(ysp) > 0.1)
            ysp *= 0.9;
        else
            ysp = 0;
    }
    
    if (attState == 0)
    {
        if (t++ == 300)
        {
            if (attNext == 1)
            {
                with (o38_Mas)
                    scrSfx(soundDroneFlame, 50, false, false);
            }
            else
            {
                with (o38_Mas)
                    scrSfx(soundDroneForce, 50, false, false);
            }
            
            t = 0;
            
            if (verify(oPlayer))
                bdirAim = point_direction(x, y, oPlayer.x, oPlayer.y);
            else
                bdirAim = 270;
            
            bdir = bdirAim;
            attState = attNext;
        }
    }
    else if (attState == 1)
    {
        if (t++ == 5)
        {
            t = 0;
            step++;
            
            if (verify(oPlayer))
            {
                bdirAim = point_direction(x, y, oPlayer.x, oPlayer.y);
                var ang = scrAngleDiff(bdirAim, bdir);
                
                if (ang < 0)
                    bdir -= 5;
                else
                    bdir += 5;
                
                bdir = scrWrap(bdir, 360);
            }
            
            var _x = x + lengthdir_x(6, bdir);
            var _y = y + lengthdir_y(6, bdir);
            var bul = instance_create(_x, _y, o38_Bullet04);
            bul.direction = bdir;
            bul.speed = 3;
        }
        
        if (step > 30)
        {
            step = 0;
            attNext = scrChoose(1, 2);
            attState = 0;
            
            if (verify(oPlayer))
            {
                if (point_distance(x, y, oPlayer.x, oPlayer.y) > 128)
                {
                    xc = round(x / 16) * 16;
                    yc = round(y / 16) * 16;
                    state = 0;
                }
            }
            else
            {
                xc = round(x / 16) * 16;
                yc = round(y / 16) * 16;
                state = 0;
            }
        }
    }
    else if (attState == 2)
    {
        if (fflash < 8)
            fflash++;
        else
            fflash = 0;
        
        var ufo = collision_circle(x, y, 24, o38_Ufo, 0, 0);
        
        if (verify(ufo))
        {
            var dir = point_direction(x, y, o38_Ufo.x, o38_Ufo.y);
            ufo.xSpeedXtra += lengthdir_x(0.25, dir);
            ufo.ySpeedXtra += lengthdir_y(0.25, dir);
            
            with (ufo)
            {
                xSpeedXtra = clamp(xSpeedXtra, -1, 1);
                ySpeedXtra = clamp(ySpeedXtra, -1, 1);
            }
        }
        
        if (t++ == 360)
        {
            t = 0;
            fflash = 0;
            attNext = scrChoose(1, 2);
            attState = 0;
            
            if (verify(oPlayer))
            {
                if (point_distance(x, y, oPlayer.x, oPlayer.y) > 128)
                {
                    xc = round(x / 16) * 16;
                    yc = round(y / 16) * 16;
                    state = 0;
                }
            }
            else
            {
                xc = round(x / 16) * 16;
                yc = round(y / 16) * 16;
                state = 0;
            }
        }
    }
}

scrMovX(xsp);
scrMovY(ysp);
image_index %= 2;
