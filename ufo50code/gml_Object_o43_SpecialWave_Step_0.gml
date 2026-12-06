event_inherited();
deltaY = 0;

if (team == 1)
{
    if (deltaX < 0)
        deltaX = 0;
    
    deltaX += 0.07;
}
else
{
    if (deltaX > 0)
        deltaX = 0;
    
    deltaX -= 0.07;
}

if (justBounced || justCollided || instance_place(x, y, o43_SpecialGear) || x > 342 || x < 42)
{
    var bananaPeel = instance_place(x, y, o43_BananaPeel);
    
    with (bananaPeel)
        instance_destroy();
    
    if (beanbagCarrier)
    {
        if (x > 342)
            x = 342;
        
        instance_create(x, y, o43_Beanbag);
    }
    
    instance_destroy();
}
