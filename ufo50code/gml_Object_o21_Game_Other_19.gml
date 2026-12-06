if (subState == 0)
{
    subState = 1;
    dPos = 0;
    percent = 100;
    targetPercent = 100;
    
    if (shells >= CHERRY_TARGET)
        scrWin(2);
    else
        scrWin(1);
    
    scrSaveGame(0);
    dialogue = false;
    
    if (shells < CHERRY_TARGET)
    {
        dialogue[0] = scrString("ending101");
        dialogue[1] = scrString("ending102");
        dialogue[2] = scrString("ending103");
        dialogue[3] = scrStringExt("ending104", string(shells), 0, 0);
        dialogue[4] = scrString("ending105");
        dialogue[5] = scrString("ending106");
        dialogue[6] = scrString("ending107");
        dialogue[7] = scrString("ending108");
        dialogue[8] = scrString("ending109");
        dialogue[9] = scrString("ending110");
    }
    else
    {
        dialogue[0] = scrString("ending201");
        dialogue[1] = scrString("ending202");
        dialogue[2] = scrString("ending203");
        dialogue[3] = scrString("ending204");
        dialogue[4] = scrString("ending205");
        dialogue[5] = scrString("ending206");
        dialogue[6] = scrString("ending207");
        dialogue[7] = scrString("ending208");
        dialogue[8] = scrString("ending209");
        dialogue[9] = scrString("ending210");
        dialogue[10] = scrString("ending211");
        dialogue[11] = scrString("ending212");
        dialogue[12] = scrString("ending213");
        dialogue[13] = scrString("ending214");
        dialogue[14] = scrString("ending215");
        dialogue[15] = scrString("ending216");
        dialogue[16] = scrString("ending217");
        dialogue[17] = "";
        dialogue[18] = scrString("ending218");
        dialogue[19] = scrString("ending219");
    }
}

if (subState == 1)
{
    if (dPos >= array_length(dialogue))
    {
        subState = 3;
        exit;
    }
    
    if (dialogue[dPos] == "")
    {
        subState = 100;
        stateTimer = 0;
        
        with (o21_FirstWalrus)
        {
            image_speed = 0;
            image_index = 0;
        }
        
        exit;
    }
    
    scrSfx(o21_Game.soundText, 65, true);
    scrMessageSet(dialogue[dPos]);
    scrMessageInsertBreaks(160);
    dPos++;
    
    with (o21_FirstWalrus)
        image_speed = 0.1;
    
    subState++;
    stateTimer = 0;
}

if (subState == 2)
{
    if (textMessagePos == textMessageLength)
        mute(o21_Game.soundText);
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        mute(o21_Game.soundText);
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        subState = 1;
    }
    
    if (textMessagePos >= textMessageLength)
    {
        stateTimer++;
        
        if (stateTimer >= 100)
        {
            with (o21_FirstWalrus)
            {
                image_speed = 0;
                image_index = 0;
            }
        }
    }
}

if (subState >= 100)
{
    stateTimer++;
    
    if (stateTimer == 16)
    {
        scrSfx(soundWalrusBark, 50);
        
        with (o21_FirstWalrus)
        {
            image_speed = 0;
            image_index = 1;
        }
    }
    else if (stateTimer == 48)
    {
        with (o21_FirstWalrus)
        {
            image_speed = 0;
            image_index = 0;
        }
    }
    else if (stateTimer == 64)
    {
        stateTimer = 0;
        subState++;
        
        if (subState >= 103)
        {
            dPos++;
            subState = 1;
            scrMessageSet("");
        }
    }
}

if (subState == 3)
{
    muteBGM();
    subState++;
    stateTimer = 0;
}

if (subState == 4)
{
    stateTimer++;
    
    if (stateTimer >= 32)
    {
        room_goto(rm21_Waldorf);
        subState++;
        exit;
    }
}

if (subState == 5)
{
    tile_layer_delete(5000);
    
    for (var i = 0; i < room_width; i += 64)
        tile_add(bg21_Waldorf, 0, 0, 64, 608, i, 0, 5000);
    
    subState++;
    exit;
}

if (subState == 6)
{
    subState++;
    stateTimer = 0;
    scrTransition(7, 16, 0, -1, true);
    set_view(0, 392);
    __view_set(e__VW.HBorder, 0, 170);
    __view_set(e__VW.VBorder, 0, 100);
    __view_set(e__VW.Object, 0, o21_Camera);
    
    with (o21_Camera)
    {
        x = 0;
        y = room_height;
    }
    
    scr21_ClearObjects();
    bgTileSet = 1;
    
    for (var i = 0; i < 384; i += 64)
        instance_create(i, 576, o21_SleepPlatform);
    
    mainWalrus = -4;
    
    for (var i = 0; i < 384; i += 32)
    {
        var wal = instance_create(i, 560, o21_SleepingWalrus);
        
        with (wal)
        {
            faceDirection = scrChoose(1, -1);
            x = scrChoose(x - 8, x, x + 8);
            depth = scrChoose(105, 104, 103, 102, 101);
            
            if (i == 192)
            {
                depth = 100;
                sprite_index = s21_Waldorf;
                other.mainWalrus = id;
                
                if (other.shells >= other.CHERRY_TARGET)
                    faceDirection = -1;
            }
        }
    }
}

if (subState == 7)
{
    stateTimer++;
    
    if (stateTimer >= 96)
    {
        scrSfx(soundWakeUp, 10);
        subState++;
        stateTimer = 0;
        
        with (mainWalrus)
        {
            state = STATE_AWAKENED;
            timer = 0;
        }
    }
}

if (subState == 8)
{
    stateTimer++;
    
    if (stateTimer >= 128)
    {
        subState++;
        stateTimer = 0;
        
        with (mainWalrus)
        {
            state = STATE_SIT;
            timer = 0;
        }
    }
}

if (subState == 9)
{
    stateTimer++;
    
    if (stateTimer >= 56)
    {
        if (shells < CHERRY_TARGET)
        {
            scrSfx(soundWarnOthers, 15);
            subState++;
            stateTimer = 0;
            
            with (mainWalrus)
            {
                state = STATE_SHOUT;
                timer = 0;
            }
        }
        else
        {
            subState = 20;
            stateTimer = 0;
            
            with (mainWalrus)
            {
                state = STATE_NONE;
                image_index = FRAME_LOOK_TO_SEA1;
                timer = 0;
            }
            
            instance_create(64, 472, o21_Ship);
        }
    }
}

if (subState == 10)
{
    stateTimer++;
    
    if (stateTimer >= 32)
    {
        subState++;
        stateTimer = 0;
        
        with (mainWalrus)
        {
            state = STATE_SIT;
            timer = 0;
        }
    }
}

if (subState == 11)
{
    stateTimer++;
    
    if (stateTimer >= 48)
    {
        scrSfx(soundWakeUp, 20);
        subState++;
        stateTimer = 0;
        
        with (o21_SleepingWalrus)
        {
            if (id != other.mainWalrus)
            {
                awakeTimer = scrIRandomRange(1, 32);
                timer = 0;
            }
        }
    }
}

if (subState == 12)
{
    stateTimer++;
    
    if (stateTimer >= 128)
    {
        scrBGM(bgm21_ending);
        subState++;
        stateTimer = 0;
        
        with (mainWalrus)
        {
            state = STATE_RUNNING;
            faceDirection = 1;
            timer = 0;
        }
        
        with (o21_SleepingWalrus)
        {
            if (id != other.mainWalrus)
            {
                state = STATE_SIT;
                timer = 0;
            }
        }
    }
}

if (subState == 13)
{
    stateTimer++;
    
    if (stateTimer >= 128)
    {
        subState++;
        stateTimer = 0;
        
        with (o21_SleepingWalrus)
        {
            if (id != other.mainWalrus)
            {
                runTimer = scrIRandomRange(1, 32);
                timer = 0;
            }
        }
    }
}

if (subState == 14)
{
    with (o21_SleepingWalrus)
    {
        if (!scrOnScreenEx(16))
            instance_destroy();
    }
    
    if (instance_number(o21_SleepingWalrus) == 0)
    {
        subState++;
        stateTimer = 0;
        instance_create(64, 472, o21_Ship);
    }
}

if (subState == 15)
{
    stateTimer++;
    
    if (stateTimer >= 56)
    {
        with (o21_Ship)
        {
            image_index++;
            other.stateTimer = 0;
            
            if (image_index == 6)
            {
                other.subState++;
                other.stateTimer = 0;
            }
        }
    }
}

if (subState == 16)
{
    stateTimer++;
    
    if (stateTimer >= 96)
    {
        with (o21_Ship)
            image_index++;
        
        instance_create(128, 536, o21_Hunter);
        var hunter2 = instance_create(160, 536, o21_Hunter);
        
        with (hunter2)
            sprite_index = s21_Hunter2;
        
        subState++;
        stateTimer = 0;
    }
}

if (subState == 17)
{
    stateTimer++;
    
    if (stateTimer >= 96)
    {
        scrSfx(other.soundWakeUp, 25);
        
        with (o21_Hunter)
            image_speed = 0.05;
        
        subState++;
        stateTimer = 0;
    }
}

if (subState == 18)
{
    stateTimer++;
    
    if (stateTimer >= 280)
    {
        scrTransition(14, 96, global.palette[29], -1, false);
        subState++;
    }
}

if (subState == 19)
{
    if (scrTransitionDone())
        futureState = STATE_CREDITS;
}

if (subState == 20)
{
    stateTimer++;
    
    if (stateTimer >= 56)
    {
        with (o21_Ship)
        {
            image_index++;
            other.stateTimer = 0;
            
            if (image_index == 5)
            {
                other.subState++;
                other.stateTimer = 0;
            }
        }
    }
}

if (subState == 21)
{
    stateTimer++;
    
    if (stateTimer >= 56)
    {
        stateTimer = 0;
        subState++;
    }
}

if (subState >= 22 && subState <= 24)
{
    stateTimer++;
    
    if (stateTimer == 16)
    {
        scrSfx(soundWalrusBark, 50);
        
        with (mainWalrus)
            image_index = FRAME_LOOK_TO_SEA2;
    }
    else if (stateTimer == 48)
    {
        with (mainWalrus)
            image_index = FRAME_LOOK_TO_SEA1;
    }
    else if (stateTimer == 64)
    {
        stateTimer = 0;
        subState++;
    }
}

if (subState == 25)
{
    stateTimer++;
    
    if (stateTimer >= 64)
    {
        scrSfx(soundWaveArrives, 60);
        stateTimer = 0;
        subState++;
        instance_create(384, 472, o21_Wave);
    }
}

if (subState == 26)
{
    with (o21_Wave)
    {
        with (o21_Ship)
        {
            if (x >= other.x)
                instance_destroy();
        }
    }
    
    if (!instance_exists(o21_Ship))
        subState++;
}

if (subState == 27)
{
    stateTimer++;
    
    if (stateTimer >= 128)
    {
        stateTimer = 0;
        subState++;
        
        with (mainWalrus)
            state = STATE_SIT;
    }
}

if (subState == 28)
{
    stateTimer++;
    
    if (stateTimer >= 128)
    {
        subState++;
        stateTimer = 0;
        
        with (mainWalrus)
            state = STATE_ASLEEP;
    }
}

if (subState == 29)
{
    stateTimer++;
    
    if (stateTimer >= 80)
    {
        scrBGM(bgm21_ending);
        futureState = STATE_CREDITS;
    }
}

enum e__VW
{
    XView,
    YView,
    WView,
    HView,
    Angle,
    HBorder,
    VBorder,
    HSpeed,
    VSpeed,
    Object,
    Visible,
    XPort,
    YPort,
    WPort,
    HPort,
    Camera,
    SurfaceID
}
