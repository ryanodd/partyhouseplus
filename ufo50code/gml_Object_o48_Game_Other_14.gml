for (var r = 0; r < NUM_RESOURCES; r++)
{
    if ((resTimer % 8) == 0 && resDelta[r] != 0)
        resDelta[r] = approach(resDelta[r], 0, 1);
}

if (subState == 0)
{
    with (o48_Spaceman)
    {
        disableMovement = true;
        deltaX = 0;
        deltaY = 0;
    }
    
    with (o48__Enemy)
        disabled = true;
    
    with (o48__Projectile)
        disabled = true;
    
    with (o48__Drop)
        disabled = true;
    
    messageY = 0;
    textSound = false;
    
    if (verify(speaker))
    {
        textSound = true;
        subState = 1;
    }
    else
    {
        subState = 2;
    }
}

if (textSound)
{
    if (subState == 3 || subState == 4 || subState == 7)
    {
        if (textMessagePos < textMessageLength)
            scrSfx(soundText, 10, false, false);
        else
            mute(soundText);
    }
}

if (subState == 1)
{
    messageLanguage = speaker.language;
    
    with (speaker)
        talking = true;
    
    if (messageLanguage == LANG_ALIEN && !translateOn)
        global.solutionState = true;
    
    if (speaker.role == FRIENDLY_TRADER || speaker.role == FRIENDLY_MERCHANT)
    {
        scr48_MessageLocal(speaker.message, 0);
        
        if (messageLanguage == LANG_ALIEN && !translateOn)
            messageChoice = false;
        else
            messageChoice = true;
        
        secondPage = false;
    }
    else if (speaker.role == FRIENDLY_CLUE_GIVER)
    {
        scr48_MessageLocalClue(1);
        messageChoice = false;
        secondPage = true;
    }
    else
    {
        scr48_MessageLocal(speaker.message, 0);
        messageChoice = false;
        secondPage = false;
    }
    
    subState = 3;
}

if (subState == 2)
{
    messageChoice = false;
    messageLanguage = LANG_ENGLISH;
    secondPage = false;
    subState = 3;
}

if (subState == 3)
{
    if (messageChoice)
    {
        if (fire2pressed && textMessagePos < textMessageLength)
            textMessagePos = textMessageLength;
        
        if (textMessagePos >= textMessageLength)
        {
            mute(soundText);
            scrSfx(soundNavi, 20);
            fire2pressed = false;
            subState = 5;
        }
    }
    else if (fire2pressed && textMessagePos < textMessageLength)
    {
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        if (secondPage)
        {
            scr48_MessageLocalClue(2);
            subState = 4;
            fire2pressed = false;
        }
        else
        {
            subState = 10;
        }
    }
}

if (subState == 4)
{
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        if (messageChoice)
            subState = 5;
        else
            subState = 10;
    }
}

if (subState == 5)
{
    if (pressUp || pressDown)
    {
        scrSfx(soundNavi, 20);
        messageY = !messageY;
    }
    
    if (fire2pressed)
    {
        subState = 6;
        fire2pressed = false;
    }
}

if (subState == 6)
{
    if (verify(speaker))
    {
        if (speaker.role == FRIENDLY_TRADER)
        {
            if (messageY == 0)
            {
                if (resources[speaker.giveResource] < speaker.giveAmount)
                {
                    scrSfx(soundTradeFail, 25);
                    
                    if (speaker.valence == 1)
                        scr48_MessageLocal("trader_fail_pos", 0);
                    else
                        scr48_MessageLocal("trader_fail_neg", 0);
                    
                    if (messageLanguage == LANG_ENGLISH || translateOn)
                        resBlink[speaker.giveResource] = 64;
                    
                    subState = 7;
                }
                else
                {
                    scrSfx(soundTradeSuccess, 25);
                    resources[speaker.giveResource] -= speaker.giveAmount;
                    resDelta[speaker.giveResource] -= speaker.giveAmount;
                    resources[speaker.getResource] += speaker.getAmount;
                    resDelta[speaker.getResource] += speaker.getAmount;
                    resources[speaker.getResource] = min(resources[speaker.getResource], RESOURCE_MAX);
                    
                    if (speaker.valence == 1)
                        scr48_MessageLocal("trader_success_pos", 0);
                    else
                        scr48_MessageLocal("trader_success_neg", 0);
                    
                    subState = 3;
                }
            }
            
            if (messageY == 1)
                subState = 10;
        }
        
        if (speaker.role == FRIENDLY_MERCHANT)
        {
            if (messageY == 0)
            {
                if (resources[speaker.giveResource] < speaker.giveAmount)
                {
                    scrSfx(soundTradeFail, 25);
                    
                    if (speaker.valence == 1)
                        scr48_MessageLocal("merchant_fail_pos", 0);
                    else
                        scr48_MessageLocal("merchant_fail_neg", 0);
                    
                    if (messageLanguage == LANG_ENGLISH || translateOn)
                        resBlink[speaker.giveResource] = 64;
                    
                    subState = 7;
                }
                else
                {
                    scrSfx(soundTradeSuccess, 25);
                    resources[speaker.giveResource] -= speaker.giveAmount;
                    resDelta[speaker.giveResource] -= speaker.giveAmount;
                    var spawnObj, spawnImage;
                    
                    if (speaker.getResource == NUM_ITEMS)
                    {
                        spawnObj = o48_TreasureMap;
                        spawnImage = 2;
                        boughtMapPart = true;
                    }
                    else
                    {
                        spawnObj = o48_Item;
                        spawnImage = speaker.getResource;
                    }
                    
                    var leftBound = pX * ATOM_WIDTH_PIX;
                    var rightBound = (pX * ATOM_WIDTH_PIX) + (TILE_DIM * ATOM_WIDTH_TILE);
                    var boughtItem = -4;
                    
                    with (o48_Spaceman)
                    {
                        var _x = scrQuantize(x - 8, 16);
                        var _y = scrQuantize(y - 8, 16);
                        boughtItem = instance_create(_x - 32, _y, spawnObj);
                        
                        with (boughtItem)
                        {
                            if (instance_place(x, y, oJTopDown_Wall) || instance_place(x, y - 16, oJTopDown_Wall))
                                x += 64;
                            
                            if (instance_place(x, y, oJTopDown_Wall) || instance_place(x, y - 16, oJTopDown_Wall))
                            {
                                x -= 64;
                                y += 16;
                            }
                            
                            if (instance_place(x, y, oJTopDown_Wall) || instance_place(x, y - 16, oJTopDown_Wall))
                                x += 64;
                            
                            if (instance_place(x, y, oJTopDown_Wall) || instance_place(x, y - 16, oJTopDown_Wall))
                            {
                                x -= 64;
                                y += 16;
                            }
                            
                            if (instance_place(x, y, oJTopDown_Wall) || instance_place(x, y - 16, oJTopDown_Wall))
                                x += 64;
                            
                            if (instance_place(x, y, oJTopDown_Wall) || instance_place(x, y - 16, oJTopDown_Wall))
                            {
                                x = _x;
                                y = _y;
                            }
                            
                            image_index = spawnImage;
                            xPos = o48_Game.pX;
                            yPos = o48_Game.pY;
                        }
                    }
                    
                    if (speaker.valence == 1)
                        scr48_MessageLocal("merchant_success_pos", 0);
                    else
                        scr48_MessageLocal("merchant_success_neg", 0);
                    
                    speaker.role = FRIENDLY_RAMBLER;
                    
                    if (speaker.valence == 1)
                        speaker.message = "merchant_soldout_pos";
                    else
                        speaker.message = "merchant_soldout_neg";
                    
                    subState = 7;
                }
            }
            
            if (messageY == 1)
                subState = 10;
        }
    }
}

if (subState == 7)
{
    if (fire2pressed && textMessagePos < textMessageLength)
        textMessagePos = textMessageLength;
    else if (fire2pressed)
        subState = 10;
}

if (subState == 10)
{
    if (stateTimer >= 1)
    {
        if (endState)
        {
            if (endState == END_WIN)
                futureState = STATE_ENDING;
            
            if (endState == END_GAME_OVER)
                futureState = STATE_GAME_OVER;
            
            exit;
        }
        else
        {
            subState++;
        }
    }
    
    stateTimer++;
}

if (subState == 11)
{
    if (bgmBuffer != -4)
    {
        if (!inDungeon)
            scrBGM(bgm48_overworld);
        else
            scrBGM(bgm48_dungeon);
        
        bgmBuffer = -4;
    }
    
    scrMessageSet("");
    
    with (speaker)
        talking = false;
    
    speaker = -4;
    
    with (o48_Spaceman)
        disableMovement = false;
    
    with (o48__Enemy)
        disabled = false;
    
    with (o48__Projectile)
        disabled = false;
    
    with (o48__Drop)
        disabled = false;
    
    futureState = STATE_PLAY;
}
