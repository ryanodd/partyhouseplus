event_inherited();

if (state < 1)
    exit;

if (state == 1)
{
    if (t++ == 60)
    {
        t = 0;
        state = 2;
    }
}
else if (state == 2)
{
    if (photoed)
        photoed = false;
    
    x -= spdIntro;
    body.x = x + 8;
    neck[5].x = x + 16;
    
    if (x <= 4488)
    {
        x = 4488;
        body.x = x + 8;
        body.image_speed = 0;
        body.image_index = 0;
        neck[5].x = x + 16;
        spdAtk = 4;
        state = 3;
    }
}

if (state == 3)
{
    if (photoed)
        photoed = false;
    
    var xMov = lengthdir_x(spdAtk, dir);
    var yMov = lengthdir_y(spdAtk, dir);
    
    if (!place_meeting(xMov, y, oBlockPar))
        x += xMov;
    
    if (!place_meeting(x, y, oBlockPar))
        yy += yMov;
    
    if (spdAtk > -1)
    {
        spdAtk -= 0.1;
    }
    else
    {
        headPos = scrIRandomRange(0, 3);
        
        while (headPos == headPosPre)
            headPos = scrIRandomRange(0, 3);
        
        headPosPre = headPos;
        state = 11;
    }
}

if (photoed)
{
    if (state >= 10)
    {
        if (!photoTrig)
        {
            photoTrig = true;
            invincibleP = invincible;
            invincible = 0;
            imgP = image_index;
            image_index = 1;
        }
        
        exit;
    }
}

if (photoTrig)
{
    photoTrig = false;
    tDraw = 90;
    invincible = invincibleP;
    image_index = imgP;
}

if (state == 10)
{
    if (sineMod < 0.3)
        sineMod += 0.02;
    
    if (tFlame-- == 0)
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundDinolordShotA, 45);
        
        tFlame = ds_list_find_value(dsFlame, numFlame);
        numFlame++;
        
        if (numFlame == 2)
        {
            numFlame = 0;
            scrShuffle(dsFlame);
        }
        
        t -= 20;
        image_index = 2;
        invincible = 0;
        dlyFlame = 10;
        
        for (var i = 0; i < 4; i++)
        {
            var bul = instance_create(x - 16, y, o46_eBullet4);
            bul.speed = 2;
            bul.direction = 150 + (20 * i);
        }
    }
    
    if (dlyFlame != -1)
    {
        if (dlyFlame-- == 0)
        {
            dlyFlame = -1;
            invincible = 3;
            image_index = 0;
        }
    }
    
    if (t++ == 40)
    {
        t = 0;
        spdHead = 0;
        dlyFlame = -1;
        
        if (scrIRandomRange(0, 3) == 0)
        {
            headPos = scrIRandomRange(0, 3);
            
            while (headPos == headPosPre)
                headPos = scrIRandomRange(0, 3);
            
            headPosPre = headPos;
            state = 11;
        }
        else
        {
            var atkMode = scrIRandomRange(0, 1);
            
            if (atkMode == 0)
            {
                state = 20;
            }
            else if (atkMode == 1)
            {
                headPos = 4;
                state = 30;
            }
        }
    }
}
else if (state == 11)
{
    if (sineMod < 0.3)
        sineMod += 0.02;
    
    if (spdAtk < 0)
    {
        var xMov = lengthdir_x(spdAtk, dir);
        var yMov = lengthdir_y(spdAtk, dir);
        
        if (!place_meeting(xMov, y, oBlockPar))
            x += xMov;
        
        if (!place_meeting(x, y, oBlockPar))
            yy += yMov;
        
        spdAtk += 0.035;
    }
    
    if (point_distance(x, yy, xPos[headPos], yPos[headPos]) >= 1)
    {
        spdHead += 0.002;
        x += ((xPos[headPos] - x) * spdHead);
        yy += ((yPos[headPos] - yy) * spdHead);
    }
    else
    {
        spdHead = 0;
        x = xPos[headPos];
        yy = yPos[headPos];
        state = 10;
    }
}
else if (state == 20)
{
    if (sineMod > 0)
        sineMod -= 0.02;
    
    t++;
    
    if (t >= 60)
    {
        wImg += 0.25;
        
        if (wImg >= 2)
            wImg -= 2;
    }
    
    if (t == 60)
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundDinolordWarn, 45);
        
        dir = 180;
        var pp = scr46_RandomPlayer();
        
        if (verify(pp))
        {
            dir = round(point_direction(x, y, pp.x, pp.y) / 10) * 10;
            dir = max(120, min(240, dir));
        }
    }
    else if (t == 80)
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundDinolordLunge, 45);
        
        t = 0;
        sineMod = 0;
        yy += ySine;
        ySine = 0;
        invincible = 0;
        image_index = 2;
        
        if (x == 4456)
            spdAtk = 3.85;
        else
            spdAtk = 4;
        
        state++;
    }
}
else if (state == 21)
{
    var xMov = lengthdir_x(spdAtk, dir);
    var yMov = lengthdir_y(spdAtk, dir);
    
    if (!place_meeting(xMov, y, oBlockPar))
        x += xMov;
    
    if (!place_meeting(x, y, oBlockPar))
        yy += yMov;
    
    if (spdAtk > -2)
    {
        spdAtk -= 0.035;
    }
    else
    {
        headPos = scrIRandomRange(0, 3);
        
        while (headPos == headPosPre)
            headPos = scrIRandomRange(0, 3);
        
        headPosPre = headPos;
        invincible = 3;
        image_index = 0;
        state = 11;
    }
}
else if (state == 30)
{
    if (sineMod > 0)
        sineMod -= 0.02;
    
    if (point_distance(x, yy, xPos[headPos], yPos[headPos]) >= 1)
    {
        spdHead += 0.002;
        
        if (spdHead > 0.06)
        {
            invincible = 0;
            image_index = 3;
        }
        
        x += ((xPos[headPos] - x) * spdHead);
        yy += ((yPos[headPos] - yy) * spdHead);
    }
    else
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundDinolordShotB, 45);
        
        spdHead = 0;
        x = xPos[headPos];
        yy = yPos[headPos];
        fireStep = 0;
        state = 31;
    }
}
else if (state == 31)
{
    if (fireStep < 6)
    {
        if (t++ == 3)
        {
            t = 0;
            fireStep++;
            var xbul = (x - 16) + scrIRandomRange(-4, 4);
            var ybul = (y - 12) + scrIRandomRange(-4, 4);
            var bul = instance_create(xbul, ybul, o46_eBullet9);
            bul.direction = scrIRandomRange(95, 130);
            bul.speed = scrChoose(2, 3);
            var fx = instance_create(xbul, ybul, oFx2);
            fx.sprite_index = sWCircle;
            fx.image_index = 3;
            fx.depth = -55;
        }
    }
    else if (t++ == 40)
    {
        t = 0;
        invincible = 3;
        image_index = 0;
        headPos = scrIRandomRange(0, 3);
        
        while (headPos == headPosPre)
            headPos = scrIRandomRange(0, 3);
        
        headPosPre = headPos;
        state = 11;
    }
}

sine += 2;

if (sine >= 360)
    sine -= 360;

ySine += (dsin(sine) * sineMod);
y = yy + ySine;

for (var i = 0; i < 5; i++)
{
    var xn = lerp(x + 8, neck[5].x, 0.16666666666666666 * (i + 1));
    var yn = lerp(y, neck[5].y, 0.16666666666666666 * (i + 1));
    var nDist = point_distance(x + 8, y, neck[5].x, neck[5].y);
    var curve = (3 - abs(2 - i)) * 0.2;
    curve -= power(curve, 2);
    yn += (max(0, 128 - nDist) * curve * 0.5);
    neck[i].x = xn;
    neck[i].y = yn;
}

if (state > 2)
{
    if (bonusTimer > 0)
        bonusTimer--;
}

if (tDraw > 0)
    tDraw--;
