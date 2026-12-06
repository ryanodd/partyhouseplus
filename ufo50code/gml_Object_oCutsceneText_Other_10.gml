if (delayCount > 0)
{
    if (delayTick == false)
    {
        delayTick = true;
        exit;
    }
    else
    {
        delayTick = 0;
    }
}

with (scrDrawTextBoxEx(xOff, yOff, textWidth, textHeight, -100000, str[0], str[1], str[2]))
{
    drawBorder = false;
    autoClose = other.autoClose;
    alignCenter = other.alignCenter;
    soundText = other.soundText;
}

instance_destroy();
