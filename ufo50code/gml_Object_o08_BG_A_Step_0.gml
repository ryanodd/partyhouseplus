if (state == 1)
{
    if (t++ == 30)
    {
        t = 0;
        state++;
    }
}

if (state == 2)
{
    ysp += 0.015;
    yOff += ysp;
    
    with (o08_Debris)
        y += other.ysp;
    
    if (yOff >= 168)
    {
        ysp = 0;
        yOff = 168;
        state++;
    }
}
else if (state == 3)
{
    if (t++ == 60)
    {
        t = 0;
        
        with (o08_Mas)
        {
            if (state == GAMESTATE_BOSS_PRE)
                state = GAMESTATE_BOSS_START;
        }
        
        state = 0;
    }
}
else if (state == 11)
{
    if (t++ == 30)
    {
        t = 0;
        
        if (global.gv08_stage == 1 || global.gv08_stage == 3)
        {
            ySin = 90;
        }
        else if (global.gv08_stage == 4)
        {
            with (o08_Mas)
                debrisOn = false;
        }
        
        state = 12;
    }
}
else if (state == 12)
{
    ysp -= 0.015;
    yOff += ysp;
    
    with (o08_Debris)
        y += other.ysp;
    
    if (yOff <= 0)
    {
        ysp = 0;
        yOff = 0;
        
        with (oPlayer)
            spriteFree = true;
        
        state = 13;
    }
}
else if (state == 13)
{
    if (t++ == 60)
    {
        t = 0;
        
        with (o08_Mas)
        {
            if (state == GAMESTATE_TO_NEXT_STAGE)
                state = GAMESTATE_TRANSITION;
        }
        
        if (global.gv08_stage == 4)
        {
            with (o08_Wall)
            {
                var w2 = instance_create(x, y, o08_Wall2);
                w2.d = 0;
                w2.step = -5;
                w2 = instance_create(x, y, o08_Wall2);
                w2.d = 1;
                w2.step = -2;
            }
        }
        
        state = 0;
    }
}

if (state == 11)
    exit;

if (global.gv08_stage == 0)
{
    ySin = scrWrap(ySin + 2, 360);
    
    for (var i = 0; i < 3; i++)
        dy[0][i] += (dsin(ySin + (120 * i)) * 0.03);
}
else if (global.gv08_stage == 1)
{
    ySin = scrWrap(ySin + 2, 360);
    
    for (var i = 0; i < 3; i++)
        dx[1][i] += (dsin(ySin + (120 * i)) * 0.03);
}
else if (global.gv08_stage == 2)
{
    if (tAnim++ >= 40)
    {
        tAnim = 0;
        
        for (var i = 0; i < 9; i++)
        {
            di[2][i]++;
            
            if (di[2][i] >= 3)
                di[2][i] -= 3;
        }
    }
}
else if (global.gv08_stage == 3)
{
    ySin = scrWrap(ySin + 2, 360);
    
    for (var i = 0; i < 3; i++)
        dx[3][i] += (dsin(ySin + (120 * i)) * 0.03);
}
else if (global.gv08_stage == 4)
{
    if (!fireWall)
    {
        if (tAnim++ >= 10)
        {
            tAnim = 0;
            
            for (var i = 0; i < 7; i++)
            {
                di[4][i]++;
                
                if (di[4][i] >= 4)
                    di[4][i] -= 4;
            }
        }
    }
    else if (tAnim++ >= 47)
    {
        tAnim = 0;
    }
}
