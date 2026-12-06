function scr48_MessageLocalClue(arg0)
{
    if (arg0 == 1)
    {
        var xDiff = obscureH - pX;
        var yDiff = obscureK - pY;
        var xMessage;
        
        if (xDiff < 0)
        {
            if (abs(xDiff) == 1)
                xMessage = scrStringVal("secret_west_singular", abs(xDiff));
            else
                xMessage = scrStringVal("secret_west_plural", abs(xDiff));
        }
        else if (abs(xDiff) == 1)
        {
            xMessage = scrStringVal("secret_east_singular", abs(xDiff));
        }
        else
        {
            xMessage = scrStringVal("secret_east_plural", abs(xDiff));
        }
        
        var yMessage;
        
        if (yDiff < 0)
        {
            if (abs(yDiff) == 1)
                yMessage = scrStringVal("secret_north_singular", abs(yDiff));
            else
                yMessage = scrStringVal("secret_north_plural", abs(yDiff));
        }
        else if (abs(yDiff) == 1)
        {
            yMessage = scrStringVal("secret_south_singular", abs(yDiff));
        }
        else
        {
            yMessage = scrStringVal("secret_south_plural", abs(yDiff));
        }
        
        var dirMessage;
        
        if (xDiff != 0 && yDiff != 0)
            dirMessage = scrStringVal("secret_2step", xMessage, yMessage);
        else if (xDiff != 0)
            dirMessage = scrStringVal("secret_1step", xMessage);
        else
            dirMessage = scrStringVal("secret_1step", yMessage);
        
        scrMessageSet(dirMessage);
        scrMessageInsertBreaks(MESSAGE_LINE_LENGTH * 8);
    }
    
    if (arg0 == 2)
    {
        var str = scrStringExt(clueMessage, "*", MESSAGE_MAX, 0);
        scrMessageSet(str);
        scrMessageInsertBreaks(MESSAGE_LINE_LENGTH * 8);
    }
}
