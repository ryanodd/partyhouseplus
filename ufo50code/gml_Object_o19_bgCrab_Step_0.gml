if (state == 0)
{
    if (t-- <= 0)
    {
        t = 0;
        face = scrChoose(-1, 1);
        state++;
    }
}
else if (state == 1)
{
    if (t++ >= 3)
    {
        t = 0;
        
        if (place_meeting(x + face, y, oBlockPar) || !position_meeting(x + 8 + (9 * face), y + 9, oBlockPar))
            face *= -1;
        
        x += (2 * face);
        image_index++;
        
        if ((x % 8) == 0 && scrIRandomRange(0, 3) == 0)
        {
            t = scrChoose(10, 30, 60);
            state = 0;
        }
    }
}
