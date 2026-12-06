if (state == 0)
{
    if (fadeCount > 0)
    {
        fadeCount -= 1;
    }
    else
    {
        fadeCount = fadeCountMax;
        state = 1;
    }
}
else if (state == 1)
{
    if (fadeCount > 0)
    {
        fadeCount -= 1;
    }
    else
    {
        imageFrame += 1;
        state = 100;
    }
}
else if (state == 2)
{
    if (fadeCount > 0)
    {
        fadeCount -= 1;
    }
    else if (currImage == imageEnd)
    {
        fadeCount = fadeCountBlack;
        state = 3;
    }
    else
    {
        imageFrame += 1;
        fadeCount = fadeCountBlack;
        state = 0;
    }
}
else if (state == 3)
{
    if (fadeCount > 0)
        fadeCount -= 1;
    else
        instance_destroy();
}
else if (!instance_exists(oTextBox))
{
    if (imageCount == imageLen[currImage])
    {
        currImage += 1;
        imageFrame += 1;
        imageCount = 0;
        fadeCount = fadeCountMax;
        state = 2;
    }
    else
    {
        scrDrawTextBoxOpenedEx(0, 144, 384, 64, -1000, str1[currText], str2[currText], str3[currText]);
        oTextBox.drawBorder = false;
        
        if (autoPlay)
            oTextBox.autoClose = true;
        
        currText += 1;
        imageCount += 1;
    }
}
else
{
    if (!autoPlay)
    {
        with (oTextBox)
        {
            if (fire2)
                oDCut.skipCount += 1;
            else
                oDCut.skipCount = 0;
        }
    }
    else
    {
        with (oTextBox)
        {
            if (other.skippable && fire2pressed)
            {
                with (oDCut)
                    instance_destroy();
                
                instance_destroy();
            }
        }
    }
    
    if (skipCount >= 80)
    {
        with (oTextBox)
            instance_destroy();
        
        instance_destroy();
    }
}
