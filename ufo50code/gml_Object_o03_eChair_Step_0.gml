if (!init)
{
    var xTest = x;
    
    while (!place_meeting(xTest, y, o03_eChairEnd))
        xTest -= 16;
    
    borderLeft = instance_place(xTest, y, o03_eChairEnd);
    xTest = x;
    
    while (!place_meeting(xTest, y, o03_eChairEnd))
        xTest += 16;
    
    borderRight = instance_place(xTest, y, o03_eChairEnd);
    init = true;
}

if (global.halfTime == 0)
{
    if (trig == 0)
    {
        if (place_meeting(x, y, borderLeft))
            trig = 1;
        
        if (place_meeting(x, y, borderRight))
            trig = 2;
    }
    else if (trig == 2)
    {
        if (xSpeed > -1)
        {
            xSpeed -= 0.02;
        }
        else
        {
            dir = -1;
            trig = 0;
        }
    }
    else if (trig == 1)
    {
        if (xSpeed < 1)
        {
            xSpeed += 0.02;
        }
        else
        {
            dir = 1;
            trig = 0;
        }
    }
    
    x += xSpeed;
    sine += 5;
    
    if (sine > 360)
        sine -= 360;
    
    ySpeed = sin(degtorad(sine)) * 0.7;
    y += ySpeed;
    
    if (kSpeed != 0)
    {
        x += kSpeed;
        
        if (abs(kSpeed) > 0.2)
        {
            kSpeed *= 0.9;
        }
        else
        {
            x = round(x);
            kSpeed = 0;
        }
    }
}

if (knockback == 0)
{
    if (life == 1)
    {
        knockback = 1;
        
        if (instance_exists(oPlayer))
        {
            if (oPlayer.x < (x + 8))
                kSpeed = 4;
            else
                kSpeed = -4;
        }
    }
}

if (place_meeting(x, y, oBlockPar))
    scrUFOeDamageA(false);
