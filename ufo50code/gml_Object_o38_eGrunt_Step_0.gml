event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t++ == 3)
    {
        t = 0;
        image_index++;
        
        if (image_index > ((3 * color) + 2))
            image_index -= 3;
        
        if (place_meeting(x + (2 * face), y, oBlockPar) || !place_meeting(x + (4 * face), y + 8, oBlockPar))
            face *= -1;
        
        x += face;
        
        if ((image_index % 3) == 0)
        {
            if (scrIRandomRange(0, srand) == 0)
            {
                if (color == 0)
                    t = 60;
                else
                    t = scrChoose(10, 20, 30, 40);
                
                state++;
            }
        }
        
        var ladderUp = instance_place(x, y, o38_Ladder);
        var ladderDown = instance_place(x, y + 8, o38_Ladder);
        var climbUp = false;
        var climbDown = false;
        
        if (ladderUp)
        {
            if (x == (ladderUp.x + 8))
                climbUp = true;
        }
        
        if (ladderDown)
        {
            if (x == (ladderDown.x + 8))
                climbDown = true;
        }
        
        if ((climbUp || climbDown) && scrIRandomRange(0, 3) == 0)
        {
            t = 0;
            
            if (climbUp && climbDown)
                climbDir = scrChoose(-1, 1);
            else if (climbUp)
                climbDir = -1;
            else
                climbDir = 1;
            
            image_index = 12 + color;
            face = 1;
            state = 2;
        }
    }
}
else if (state == 1)
{
    if (t-- == 0)
        state = 0;
}
else if (state == 2)
{
    if (t++ == 3)
    {
        t = 0;
        face *= -1;
        y += climbDir;
        
        if (((y - 12) % 16) == 0 && !place_meeting(x, y, oBlockPar) && place_meeting(x - 1, y + 1, oBlockPar))
        {
            face = scrChoose(-1, 1);
            image_index = 3 * color;
            state = 0;
        }
    }
}
