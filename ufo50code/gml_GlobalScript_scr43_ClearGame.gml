function scr43_ClearGame()
{
    bagsInPlay = 0;
    
    with (o43_Athlete)
        instance_destroy();
    
    with (o43_Beanbag)
        instance_destroy();
    
    with (o43__CourtObject)
        instance_destroy();
    
    with (o43_BeanbagPassed)
        instance_destroy();
    
    with (o43_BeanbagTester)
        instance_destroy();
    
    with (o43_WaterPuddle)
        instance_destroy();
    
    with (o43_Vortex)
        instance_destroy();
    
    with (o43_Quake)
        instance_destroy();
    
    with (o43_Repel)
        instance_destroy();
    
    with (o43_Magnet)
        instance_destroy();
    
    with (o43_WaterBalloonIcon)
        instance_destroy();
    
    with (o43_WaterBalloon)
        instance_destroy();
    
    with (o43_WavyBag)
        instance_destroy();
    
    with (o43_Draftable)
        instance_destroy();
    
    with (o43_Coach)
    {
        objectToThrow = false;
        visible = false;
    }
}
