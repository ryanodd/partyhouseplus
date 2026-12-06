if (mashProtectionCount > 0)
    mashProtectionCount -= 1;

if (room == rmTitleScreens)
    scrGetInputMerged();
else
    scrGetInput(currPlayer);

if (opened && yesNo)
{
    if (pressUp || pressDown)
    {
        if (soundNavi != -1)
            scrSfx(soundNavi, soundNaviPriority);
        
        if (yesNoSel == 0)
            yesNoSel = 1;
        else
            yesNoSel = 0;
    }
}

if (currStr == -1)
{
    if (fire2pressed && !autoClose && mashProtectionCount == 0)
    {
        currStr = 4;
        opened = true;
        alarm[11] = -1;
        
        if (yesNoPosX == -1)
            yesNoPosX = (x + width) - 8;
        
        if (yesNoPosY == -1)
            yesNoPosY = y + height + 16;
    }
}
else if (currStr > 0 && currStr < 4)
{
    if (soundText != -1)
    {
        if (currStr == 1 && strCount == 1)
            scrSfxLoop(soundText, soundTextPriority);
    }
    
    if (fire2pressed && !autoClose && mashProtectionCount == 0)
    {
        if (soundText != -1)
            mute(soundText);
        
        currStr = 4;
        opened = true;
    }
    else if (nextCharCount > 0)
    {
        nextCharCount -= 1;
    }
    else
    {
        strCount += 1;
        
        if (currStr == 1)
            strTemp = str[0];
        else if (currStr == 2)
            strTemp = str[1];
        else if (currStr == 3)
            strTemp = str[2];
        
        if (strCount > string_length(strTemp))
        {
            strCount = 1;
            currStr += 1;
            
            if (currStr == 4)
            {
                if (soundText != -1)
                    mute(soundText);
                
                opened = true;
            }
        }
        
        if (fire2 && !autoClose)
            nextCharCount = 1;
        else
            nextCharCount = 2;
    }
}
else if (autoClose)
{
    if (autoCloseCount > 0)
        autoCloseCount -= 1;
    else
        instance_destroy();
}
else
{
    if (!muted)
    {
        if (soundText != -1)
            mute(soundText);
        
        muted = true;
    }
    
    if (fire2pressed && mashProtectionCount == 0)
    {
        if (yesNo && callerID != -4)
        {
            if (yesNoSel == 0 && soundYes != -1)
                scrSfx(soundYes, soundYesPriority);
            
            if (yesNoSel == 1 && soundNo != -1)
                scrSfx(soundNo, soundNoPriority);
            
            if (instance_exists(callerID))
                callerID.yesNo = yesNoSel;
        }
        
        instance_destroy();
    }
}
