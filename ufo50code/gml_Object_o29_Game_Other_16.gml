if (subState == 0)
{
    currPlayer = -1;
    introPlayed = true;
    introImage = 0;
    introX = 0;
    
    if (saveStatus)
    {
        if (highestLevel[global.numPlayers] >= 2)
            subState = 10;
        else
            subState = 5;
        
        introImage = 4;
        exit;
    }
    
    scrSfx(soundText, 70, true);
    textSoundTrig = true;
    scrMessageSet(scrString("intro_1"));
    scrMessageInsertBreaks(144);
    subState++;
}
else if (subState == 1)
{
    if (textSoundTrig && textMessagePos == textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
    }
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        scrSfx(soundText, 50, true);
        textSoundTrig = true;
        introImage++;
        subState++;
        scrMessageSet(scrString("intro_2"));
        scrMessageInsertBreaks(144);
    }
}
else if (subState == 2)
{
    if (textSoundTrig && textMessagePos == textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
    }
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        scrSfx(soundText, 50, true);
        textSoundTrig = true;
        introImage++;
        subState++;
        scrMessageSet(scrString("intro_3"));
        scrMessageInsertBreaks(144);
    }
}
else if (subState == 3)
{
    if (textSoundTrig && textMessagePos == textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
    }
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        scrSfx(soundText, 50, true);
        textSoundTrig = true;
        introImage++;
        subState++;
        scrMessageSet(scrString("intro_4"));
        scrMessageInsertBreaks(144);
    }
}
else if (subState == 4)
{
    if (textSoundTrig && textMessagePos == textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
    }
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        mute(soundText);
        textSoundTrig = false;
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        introImage++;
        subState++;
    }
}
else if (subState == 5)
{
    mute(soundText);
    textSoundTrig = false;
    subState++;
    introImage = 4;
    var str = scrStringExt("intro_5", 0, 42, 4);
    scrMessageSet(str);
    introX = floor((384 - string_width(str)) / 2);
    
    for (var i = 0; i < 384; i += 32)
    {
        var block = instance_create(i, 104, o29_Block);
        
        with (block)
        {
            depth = -10;
            visible = false;
        }
    }
    
    var player = instance_create(24, 96, o29_Player);
    
    with (player)
        depth = -10;
}
else if (subState == 6)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        with (o29_Player)
            holdRight = true;
    }
    
    if (stateTimer >= 96)
    {
        with (o29_Player)
            holdRight = false;
    }
    
    if (stateTimer >= 128)
    {
        with (o29_Player)
            fire1pressed = true;
        
        with (o29_Torpedo)
            depth = -10;
    }
    
    if (stateTimer >= 288)
    {
        stateTimer = 0;
        subState++;
        var str = scrStringExt("intro_6", 0, 42, 4);
        scrMessageSet(str);
        introX = floor((384 - string_width(str)) / 2);
        
        with (o29_Player)
            instance_destroy();
        
        with (o29_Torpedo)
            instance_destroy();
        
        var player = instance_create(120, 96, o29_Player);
        
        with (player)
            depth = -10;
    }
}
else if (subState == 7)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        with (o29_Player)
            holdRight = true;
    }
    
    if (stateTimer >= 96)
    {
        with (o29_Player)
            holdRight = false;
    }
    
    if (stateTimer >= 128)
    {
        with (o29_Player)
        {
            holdUp = true;
            fire1pressed = true;
        }
        
        with (o29_ExplosionSmall)
            depth = -15;
    }
    
    if (stateTimer >= 288)
    {
        stateTimer = 0;
        subState++;
        var str = scrStringExt("intro_7", 0, 42, 4);
        scrMessageSet(str);
        introX = floor((384 - string_width(str)) / 2);
        
        with (o29_Player)
            instance_destroy();
        
        with (o29_ExplosionSmall)
            instance_destroy();
        
        var player = instance_create(218, 96, o29_Player);
        
        with (player)
            depth = -10;
    }
}
else if (subState == 8)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        with (o29_Player)
            holdRight = true;
    }
    
    if (stateTimer >= 96)
    {
        with (o29_Player)
            holdRight = false;
    }
    
    if (stateTimer >= 128)
    {
        with (o29_Player)
        {
            holdDown = true;
            fire1pressed = true;
        }
    }
    
    if (stateTimer >= 288)
    {
        stateTimer = 0;
        subState = 10;
        scrMessageSet("");
        scrResetSpeedRun();
        
        with (o29_Player)
            instance_destroy();
        
        with (o29_PlayerTurnToStone)
            instance_destroy();
        
        with (o29_PlayerStone)
            instance_destroy();
    }
}

if (subState == 10)
{
    mute(soundText);
    textSoundTrig = false;
    
    with (o29_Player)
        instance_destroy();
    
    with (o29_PlayerTurnToStone)
        instance_destroy();
    
    with (o29_PlayerStone)
        instance_destroy();
    
    with (o29_ExplosionSmall)
        instance_destroy();
    
    with (o29_Torpedo)
        instance_destroy();
    
    with (o29_Block)
        instance_destroy();
    
    subState++;
    scrTransition(-1, 30, 0, -100, false);
    scrMessageSet("");
}

if (subState == 11)
{
    if (scrTransitionDone())
    {
        if (numPlayers == 1)
            currPlayer = 0;
        else
            currPlayer = 1;
        
        futureState = STATE_LEVEL_SELECT;
    }
}
