if (!verify(o41_Game))
    exit;

if (disableCamera)
    exit;

if (verify(o41_Mini))
{
    var miniSpd = o41_Mini.deltaX + o41_Mini.carrierX;
    
    if (miniSpd != 0)
    {
        aX = o41_Mini.x;
    }
    else
    {
        var spd = 2;
        var dist = abs(aX - o41_Mini.x);
        
        if (dist <= spd)
            aX = o41_Mini.x;
        else if (aX < o41_Mini.x)
            aX += spd;
        else if (aX > o41_Mini.x)
            aX -= spd;
    }
    
    miniSpd = o41_Mini.deltaY;
    var creatureBelow = collision_rectangle(o41_Mini.bbox_left, o41_Mini.bbox_bottom, o41_Mini.bbox_right, o41_Mini.bbox_bottom + 1, o41__PickupCreature, 0, 0);
    var creatureSpd;
    
    if (verify(creatureBelow))
        creatureSpd = creatureBelow.deltaY;
    else
        creatureSpd = 0;
    
    if ((miniSpd != 0 || creatureSpd < 0 || !o41_Mini.gravityOn) && !o41_Mini.postPutDownTimer)
    {
        aY = o41_Mini.y;
    }
    else
    {
        var spd = 2;
        var dist = abs(aY - o41_Mini.y);
        
        if (dist <= spd)
            aY = o41_Mini.y;
        else if (aY < o41_Mini.y)
            aY += spd;
        else if (aY > o41_Mini.y)
            aY -= spd;
    }
}

x = round(aX);
y = round(aY);
