if (state == 0)
{
    t = ++t % 90;
    
    if (t == 0)
    {
        var r = scrChoose(0, 0, 0, 1, 2, 3);
        
        while (r == rPre)
            r = scrChoose(0, 1, 2, 3);
        
        rPre = r;
        
        if (r == 0)
        {
            if (scrIRandom(1) == 0)
            {
                x = xcc - 24;
                image_index = 1;
                xc = xcc - 8;
                hand[0].depth = -250;
                hand[0].state = 10;
                hand[0].pos = 1;
                hand[0].image_index = 2;
                hand[0].sineActive = false;
                hand[0].doubleCheck = false;
                hand[1].pos = 2;
                hand[1].state = 20;
            }
            else
            {
                x = xcc + 24;
                image_index = 2;
                xc = xcc + 8;
                hand[1].depth = -250;
                hand[1].state = 10;
                hand[1].pos = 1;
                hand[1].image_index = 2;
                hand[1].sineActive = false;
                hand[1].doubleCheck = false;
                hand[0].pos = 2;
                hand[0].state = 20;
            }
            
            state = 10;
        }
        else if (r == 1)
        {
            for (var i = 0; i < 2; i++)
            {
                hand[i].state = 30;
                hand[i].pos = 2;
                hand[i].image_index = 1;
            }
            
            iMouth = 1;
            state = 20;
        }
        else if (r == 2)
        {
            for (var i = 0; i < 2; i++)
            {
                hand[i].state = 30;
                hand[i].pos = 3;
                hand[i].image_index = 1;
            }
            
            iMouth = 1;
            state = 30;
        }
        else if (r == 3)
        {
            image_index = 3;
            iMouth = 2;
            state = 50;
        }
    }
}
else if (state == 20)
{
    t = ++t % 20;
    
    if (t == 0)
    {
        if (step == 0)
        {
            with (o31_Mas)
                scrSfx(soundSlorpShootA, 50, false, false);
        }
        
        var num = scrChoose(0, 1);
        var xh = hand[num].xPos[hand[num].pos];
        var yh = hand[num].yPos[hand[num].pos] + 8;
        var p = scr31_pFind(xh, yh, 1);
        
        if (p != -1)
        {
            var _dir = point_direction(xh, yy, p.x, p.y - 8);
            _dir += scrChoose(-30, -15, 0, 15, 30);
            _dir = scrQuantize(_dir, 15);
            _dir = scrWrap(_dir, 360);
            var shot = instance_create(xh, yh, o31_eFirel);
            shot.direction = _dir;
            shot.speed = 2/3;
        }
        
        step = ++step % 8;
        
        if (step == 0)
        {
            hand[0].pos = 0;
            hand[0].image_index = 0;
            hand[1].pos = 0;
            hand[1].image_index = 0;
            iMouth = 0;
            state = 0;
        }
    }
}
else if (state == 30)
{
    t = ++t % 40;
    
    if (t == 0)
    {
        with (o31_Mas)
            scrSfx(soundSlorpShootB, 40);
        
        step++;
        
        if (step <= 3)
        {
            for (var i = 0; i < 2; i++)
            {
                var xh = hand[i].xPos[hand[i].pos];
                var yh = hand[i].yPos[hand[i].pos] + 8;
                var fx = scrFX(s31_Flare, 1, xh, yh);
                fx.depth = -260;
                
                for (var j = -3; j < 5; j += 2)
                {
                    var jj = (i * 2) - 1;
                    var shot = instance_create(xh, yh, o31_eBullet1);
                    shot.direction = 270 + (10 * (j - (2 * jj)));
                    shot.speed = 2;
                }
            }
        }
        else if (step == 3)
        {
            t = 20;
        }
        else if (step > 3)
        {
            step = 0;
            hand[0].pos = 0;
            hand[0].image_index = 0;
            hand[1].pos = 0;
            hand[1].image_index = 0;
            iMouth = 0;
            state = 0;
        }
    }
}
else if (state == 50)
{
    t = ++t % 5;
    
    if (t == 0)
    {
        if (step == 0)
        {
            with (o31_Mas)
                scrSfx(soundSlorpBombSpew, 50, false, false);
        }
        
        var bomb = instance_create(x, y + 24, o31_eBomb);
        bomb.dir = 270 + (scrIRandomRange(-4, 4) * 15);
        bomb.mSpeed = 0.7 + scrRandomRange(0, 0.3);
        step = ++step % 6;
        
        if (step == 0)
        {
            image_index = 0;
            iMouth = 0;
            t = 30;
            state = 0;
        }
    }
}

tBody = ++tBody % 20;

if (tBody == 0)
    iBody = ++iBody % 2;

for (var i = 0; i < 2; i++)
{
    for (var j = 0; j < 3; j++)
    {
        var xArm = (xc - 40) + (80 * i);
        xOrb[i][j] = lerp(xArm, hand[i].x, (j + 2) / 5);
        yOrb[i][j] = lerp(y, hand[i].y, (j + 2) / 5);
        var distArm = point_distance(xArm, y, hand[i].x, hand[i].y);
        yOrb[i][j] += round(max(80 - distArm, 0) * abs(abs(j - 1) - 0.56) * 0.6);
    }
}
