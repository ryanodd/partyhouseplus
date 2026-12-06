event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 5)
    {
        t = 0;
        iLegs += 0.5;
        
        if (iLegs >= 2)
            iLegs = 0;
        
        if (place_meeting(x + (4 * face), y, oBlockPar) || !(place_meeting(x + (16 * face), y + 9, oBlockPar) || place_meeting(x + (16 * face), y + 9, oCliff)))
            face *= -1;
        
        x += (4 * face);
        
        if (((x - 8) % 16) == 0 && scrIRandomRange(0, 3) == 0)
        {
            iLegs = 0;
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (place_meeting(x, y + 9, oCliff) && scrIRandom(3) == 0)
        {
            yy = y;
            iLegs = 2;
            ysp = -1;
            yplat = y;
            state = 5;
        }
        else if (scrIRandom(3) == 0)
        {
            if (scrOnScreenEx(16))
            {
                with (o38_Mas)
                    scrSfx(soundRandarShoot, 50, false, false);
                
                for (var i = 0; i < 3; i++)
                {
                    var b = instance_create(x + (10 * face), y + 4, o38_Bullet01);
                    b.direction = (90 - (90 * face)) + (30 * (i - 1));
                    b.speed = 1.5;
                }
            }
            
            state = 2;
        }
        else
        {
            face = scrChoose(-1, 1);
            state = 0;
        }
    }
}
else if (state == 2)
{
    if (t++ >= 60)
    {
        t = 0;
        state = 0;
    }
}
else if (state == 5)
{
    ysp += 0.05;
    var j;
    
    if (y <= yplat)
        j = scrMovY(ysp);
    else
        j = scrMovGrav(ysp);
    
    if (j != 0)
    {
        iLegs = 0;
        state = 2;
    }
}
