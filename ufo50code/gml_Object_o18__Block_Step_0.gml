if (tBlink > 0)
    tBlink--;

if (moveTimer > 0)
{
    moveTimer -= 1;
    x += deltaX;
    y += deltaY;
    
    if (moveTimer == 0)
        movedTrig = true;
}
else
{
    movedTrig = false;
    
    if (sub)
    {
        if (val > 1)
        {
            scrSfx(sfx_decrease00, 45);
            tBlink = 30;
            val -= 1;
            sub = false;
        }
    }
}
