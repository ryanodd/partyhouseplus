if (crystalRevertTimer)
{
    crystalRevertTimer--;
    
    if (crystalRevertTimer <= 64)
        isFlickering = true;
    
    if (crystalRevertTimer == 0)
    {
        var _crystals = instance_create(x, y, o48_Crystals);
        
        with (_crystals)
            visible = true;
        
        instance_destroy();
    }
}
