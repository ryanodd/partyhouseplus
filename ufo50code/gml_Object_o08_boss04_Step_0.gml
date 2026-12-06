if (state == 0)
{
    if (tWarp > 1)
    {
        tWarp *= 0.9;
    }
    else
    {
        scrBGM(bgm08_boss);
        node[0] = instance_create(x - 32, y, o08_boss04b);
        node[0].dad = id;
        node[0].xOff = -32;
        node[1] = instance_create(x + 32, y, o08_boss04b);
        node[1].dad = id;
        node[1].xOff = 32;
        state = 10;
    }
}
else if (state == 10)
{
    ySin = scrWrap(ySin + 2, 360);
    ysp = dsin(ySin) * 0.15;
    ySin2 += ysp;
    var yyref = yP - ySin2 - 72;
    
    if (abs(yyref) > 1)
        yCor -= (yyref * 0.05);
    
    y = yCor + ySin2;
    
    if (stateShot == 0)
    {
        if (tShot++ == 90)
        {
            tShot = 0;
            stateShot = scrChoose(5, 10, 20);
            
            while (stateShot == stateShotPrev)
                stateShot = scrChoose(5, 10, 20);
            
            stateShotPrev = stateShot;
        }
    }
    else if (stateShot == 5)
    {
        while (xPos == xPosPre)
            xPos = scrChoose(32, 64, 96, 128, 160);
        
        xPosPre = xPos;
        
        if (x > xPos)
            xDir = -1;
        else
            xDir = 1;
        
        stateShot++;
    }
    else if (stateShot == 6)
    {
        x -= ((x - xPos) * 0.1);
        
        if (abs(x - xPos) < 1)
        {
            x = xPos;
            tShot = scrChoose(45, 60, 75);
            stateShot = 0;
        }
    }
    else if (stateShot == 10)
    {
        if (tShot++ == 40)
        {
            with (o08_Mas)
                scrSfx(soundBoss4ShotA, 65);
            
            tShot = 0;
            
            if ((stepShot % 2) == 0)
            {
                for (var i = -1; i < 2; i++)
                {
                    var bdir = 270 + (i * 30);
                    var bul = instance_create(x + lengthdir_x(20, bdir), y + lengthdir_y(20, bdir), o08_fBul02);
                    bul.direction = bdir;
                    bul.speed = 1.2;
                }
            }
            else
            {
                for (var i = -3; i < 4; i += 2)
                {
                    var bdir = 270 + (i * 15);
                    var bul = instance_create(x + lengthdir_x(20, bdir), y + lengthdir_y(20, bdir), o08_fBul02);
                    bul.direction = bdir;
                    bul.speed = 1.2;
                }
            }
            
            stepShot++;
            
            if (stepShot > 2)
            {
                stepShot = 0;
                tShot = scrChoose(30, 45);
                stateShot = 0;
            }
        }
    }
    else if (stateShot == 20)
    {
        if (tShot++ == 20)
        {
            tShot = 0;
            
            if (instance_exists(oPlayer))
            {
                with (o08_Mas)
                    scrSfx(soundBoss4ShotB, 60);
                
                with (node[stepShot])
                {
                    var bul = instance_create(x, y + 12, o08_fBul02);
                    bul.speed = 2.5;
                    bul.direction = round(point_direction(x, y + 12, oPlayer.x, oPlayer.y) / 15) * 15;
                    bul.sprite_index = s08_fBul05;
                    var fx = instance_create(xP, yP + 12, oFx2);
                    fx.sprite_index = sWCircle;
                    fx.image_index = 2;
                    fx.depth = -2;
                }
                
                stepShot++;
                
                if (stepShot > 1)
                {
                    stepShot = 0;
                    tShot = scrChoose(60, 75);
                    stateShot = 0;
                }
            }
        }
    }
}

if (iimg == 0)
{
    if (image_index >= 2)
        image_index = 0;
    
    if (life <= 50)
    {
        iimg = 2;
        image_index += 2;
        
        if (image_index >= 4)
            image_index = 2;
        
        for (var i = 0; i < 2; i++)
        {
            if (instance_exists(node[i]))
            {
                with (node[i])
                    image_index = 1;
            }
        }
    }
}
else if (image_index >= 4)
{
    image_index = 2;
}

scr08_perspective();
