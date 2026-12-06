if (fire1pressed && subState < 2)
{
    stateTimer = 0;
    subState = 2;
}

if (subState == 0)
{
    if (stateTimer == 0)
        scrBGM(bgm05_intro);
    
    scrMessageSet(INTRO_TEXT[stateTimer]);
    scrMessageInsertBreaks(INTRO_LINE_WIDTH);
    subState = 1;
}

if (subState == 1)
{
    if (fire2pressed && textMessagePos == textMessageLength)
    {
        subState = 0;
        stateTimer++;
        
        if (stateTimer == array_length(INTRO_TEXT))
        {
            stateTimer = 0;
            subState = 2;
        }
    }
    
    if (fire2pressed && textMessagePos < textMessageLength)
        textMessagePos = textMessageLength;
}

if (subState == 2)
{
    if (stateTimer == 0)
    {
        muteBGM();
        scrSfx(soundIntroThunder, 10);
    }
    
    stateTimer++;
    
    if (stateTimer > 40)
    {
        stateTimer = 0;
        subState = 3;
    }
}

if (subState == 3)
{
    var womanTargetX, womanTargetY, manTargetX, manTargetY;
    
    with (o05_Piece)
    {
        if (sprite_index == s05_TownieWoman || sprite_index == s05_TownieWomanAlt)
        {
            womanTargetX = x;
            womanTargetY = y;
        }
        
        if (sprite_index == s05_TownieMan || sprite_index == s05_TownieManAlt)
        {
            manTargetX = x;
            manTargetY = y;
        }
    }
    
    var dir = point_direction(womanX, womanY, womanTargetX, womanTargetY);
    var spd = 4;
    
    if (abs(womanX - womanTargetX) < spd && abs(womanY - womanTargetY) < spd)
    {
        womanX = womanTargetX;
        womanY = womanTargetY;
    }
    else
    {
        womanX += (spd * dcos(dir));
        womanY -= (spd * dsin(dir));
    }
    
    dir = point_direction(manX, manY, manTargetX, manTargetY);
    spd = 4;
    
    if (abs(manX - manTargetX) < spd && abs(manY - manTargetY) < spd)
    {
        manX = manTargetX;
        manY = manTargetY;
    }
    else
    {
        manX += (spd * dcos(dir));
        manY -= (spd * dsin(dir));
    }
    
    if (womanX == womanTargetX && womanY == womanTargetY && manX == manTargetX && manY == manTargetY)
    {
        state = STATE_GENERATE_NEXT_ROUND;
        subState = 0;
        stateTimer = 0;
        exit;
    }
}
