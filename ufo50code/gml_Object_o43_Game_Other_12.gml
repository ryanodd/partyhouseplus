if (subState == 0)
{
    subState = 1;
    scrBGM(bgm43_characterSelect);
    scr43_ClearGame();
    athlete[1] = false;
    athlete[2] = false;
    athlete[3] = false;
    athlete[4] = false;
    lastboss = false;
    game = 1;
    blowouts = 0;
    
    for (var i = 1; i <= 14; i++)
        chars[i][PLAYED] = false;
    
    if (charUnlock)
        numChars = 14;
    else
        numChars = 12;
    
    var xShift;
    
    if (charUnlock)
        xShift = 12;
    else
        xShift = 36;
    
    for (var i = 1; i <= numChars; i++)
        draftOptions[i] = i;
    
    for (var i = 1; i <= numChars; i++)
    {
        var draftable = instance_create((i * 24) + xShift, 110, o43_Draftable);
        
        if (verify(draftable))
        {
            draftable.sprite_index = chars[i][SPRITE];
            draftable.image_speed = 0;
            draftable.image_index = 0;
            draftable.charID = draftOptions[i];
            draftIDs[i] = draftable.id;
            
            if ((i % 2) == 0)
                draftable.image_xscale = -1;
        }
    }
    
    draftX[0] = 1;
    draftX[1] = 12;
    
    with (o43_Coach)
        visible = false;
    
    with (o43_Bumper)
        visible = false;
    
    with (o43_Bumper2)
        visible = false;
    
    inputPlayer = 3;
}

if (subState == 1)
{
    with (o43_Draftable)
        selected = false;
    
    for (var p = 0; p <= (numPlayers - 1); p++)
    {
        var t;
        
        if (playMode != COOP)
            t = p;
        else
            t = 0;
        
        var teamFull = false;
        
        if (playMode != COOP && athlete[(2 * p) + 2])
            teamFull = true;
        else if (playMode == COOP && athlete[p + 1])
            teamFull = true;
        
        if (global.numPlayers == 1 && bFire2pressed[1])
        {
            numPlayers = 2;
            global.numPlayers = 2;
            bFire2pressed[1] = false;
            scrSfx(sfx_special05, 51);
        }
        
        if (bPressRight[p] && !teamFull)
        {
            scrSfx(soundNaviB, 50);
            
            do
            {
                draftX[p]++;
                
                if (draftX[p] > numChars)
                    draftX[p] = 1;
            }
            until (draftOptions[draftX[p]]);
        }
        
        if (bPressLeft[p] && !teamFull)
        {
            scrSfx(soundNaviB, 50);
            
            do
            {
                draftX[p]--;
                
                if (draftX[p] < 0)
                    draftX[p] = numChars;
            }
            until (draftOptions[draftX[p]]);
        }
        
        var invalidPick = false;
        
        if (t == 0 && (athlete[1] == draftX[p] || athlete[2] == draftX[p]))
            invalidPick = true;
        
        if (t == 1 && (athlete[3] == draftX[p] || athlete[4] == draftX[p]))
            invalidPick = true;
        
        if (bFire2pressed[p] && !invalidPick && !teamFull)
        {
            scrSfx(soundSelectB, 60);
            var pick;
            
            if (playMode != COOP)
            {
                if (t == 0 && !athlete[1])
                    pick = 1;
                else if (t == 1 && !athlete[3])
                    pick = 1;
                else
                    pick = 2;
            }
            else if (playMode == COOP)
            {
                pick = p + 1;
            }
            
            if (t == 0)
                athlete[pick] = draftX[p];
            
            if (t == 1)
                athlete[pick + 2] = draftX[p];
            
            var currChar = draftIDs[draftX[p]];
            
            if (!verify(currChar))
                exit;
            
            with (currChar)
            {
                if (t == 0)
                {
                    var copy = instance_copy(1);
                    
                    if (verify(copy))
                    {
                        copy.x = 16 + (32 * pick);
                        copy.image_xscale = 1;
                        copy.y = 172;
                        copy.flickerTimer = 48;
                        copy.selected = false;
                    }
                }
                
                if (t == 1)
                {
                    var copy = instance_copy(1);
                    
                    if (verify(copy))
                    {
                        copy.x = 272 + (32 * pick);
                        copy.image_xscale = -1;
                        copy.y = 172;
                        copy.flickerTimer = 48;
                        copy.selected = false;
                    }
                }
                
                selected = false;
            }
            
            if (numPlayers == 1 || (numPlayers == 2 && playMode == COOP))
            {
                currChar.visible = false;
                draftOptions[draftX[p]] = false;
            }
            
            if (numPlayers == 1 && athlete[1] && athlete[2])
            {
                subState = 2;
                exit;
            }
            else if (numPlayers == 2 && playMode == VS && athlete[1] && athlete[2] && athlete[3] && athlete[4])
            {
                subState = 2;
                exit;
            }
            else if (numPlayers == 2 && playMode == COOP && athlete[1] && athlete[2])
            {
                subState = 2;
                exit;
            }
        }
        else if (bFire2pressed[p])
        {
            scrSfx(soundInactive, 60);
        }
        
        if (bFire1pressed[p] && (athlete[(2 * t) + 1] || athlete[(2 * t) + 2]))
        {
            scrSfx(soundDeselect, 60);
            
            with (o43_Draftable)
            {
                if (t == 0 && x < 192 && y > 160)
                    instance_destroy();
                
                if (t == 1 && x > 192 && y > 160)
                    instance_destroy();
            }
            
            athlete[(2 * t) + 1] = false;
            athlete[(2 * t) + 2] = false;
            
            with (o43_Draftable)
                visible = true;
            
            for (var i = 1; i <= numChars; i++)
                draftOptions[i] = i;
        }
        
        with (o43_Draftable)
        {
            if (id == other.draftIDs[other.draftX[p]])
            {
                if (!teamFull)
                    selected = true;
            }
        }
    }
    
    while (!draftOptions[draftX[0]])
    {
        draftX[0]++;
        
        if (draftX[0] > numChars)
            draftX[0] = 1;
    }
    
    while (!draftOptions[draftX[1]])
    {
        draftX[1]++;
        
        if (draftX[1] > numChars)
            draftX[1] = 1;
    }
}

if (subState == 2)
{
    stateTimer++;
    
    if (stateTimer >= 24)
    {
        if (!athlete[3])
        {
            i = scrIRandomRange(1, 12);
            
            do
            {
                i++;
                
                if (i > 12)
                    i = 1;
            }
            until (i != athlete[1] && i != athlete[2] && i != athlete[3] && i != athlete[4]);
            
            athlete[3] = i;
            i = scrIRandomRange(1, 12);
            
            do
            {
                i++;
                
                if (i > 12)
                    i = 1;
            }
            until (i != athlete[1] && i != athlete[2] && i != athlete[3] && i != athlete[4]);
            
            athlete[4] = i;
        }
        
        var i = scrIRandomRange(1, 12);
        
        while (true)
        {
            i++;
            
            if (i > 12)
                i = 1;
            
            if (i != athlete[1] && i != athlete[2] && i != athlete[3] && i != athlete[4])
            {
                with (draftIDs[i])
                    crying = true;
                
                lastboss = i;
                break;
            }
        }
        
        stateTimer = 0;
        subState = 3;
    }
}

if (subState == 3)
{
    if (numPlayers == 2 && playMode == VS)
    {
        stateTimer = 100;
        
        with (o43_Draftable)
            crying = false;
    }
    
    if (stateTimer == 0)
        scrSfx(soundCry, 61);
    
    stateTimer++;
    
    if (stateTimer >= 100)
    {
        muteBGM();
        stateTimer = 0;
        subState = 4;
        scrTransition(15, 32, 0, -20, false);
    }
}

if (subState == 4)
{
    if (scrTransitionDone())
    {
        if (global.cheatID > 0)
            futureState = STATE_MATCH_SETUP;
        else if (!shownTutorial)
            futureState = STATE_TUTORIAL;
        else
            futureState = STATE_MATCH_SETUP;
    }
}
