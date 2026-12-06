event_inherited();

if (lifeTimer)
{
    lifeTimer--;
    
    if (lifeTimer == 0)
    {
        instance_destroy();
        exit;
    }
}

if (x <= LEFT_BOUNDARY || x >= RIGHT_BOUNDARY || y <= TOP_BOUNDARY || y >= BOTTOM_BOUNDARY)
{
    if (numBounces < SHOOT_BOUNCE)
    {
        var blast = instance_create(x, y, o30_ShotBlast);
        
        with (blast)
            depth = 150;
        
        if (x <= LEFT_BOUNDARY || x >= RIGHT_BOUNDARY)
            deltaX *= -1;
        else
            deltaY *= -1;
        
        numBounces++;
    }
    else
    {
        var blast = instance_create(x, y, o30_ShotBlast);
        
        with (blast)
            depth = 150;
        
        instance_destroy();
    }
}
