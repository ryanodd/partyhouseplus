function scr29_PlantInfection(arg0)
{
    INFECT_TIME = arg0;
    var spore = instance_place(x, y, o29_Spore);
    
    if (instance_exists(spore))
    {
        plantDisease = true;
        scrFX(s29_SporeBurst, 0.3, spore.x, spore.y);
        
        with (spore)
            instance_destroy();
    }
    
    if (instance_place(x, y, o29__Water))
    {
        plantDisease = false;
        plantCounter = 0;
    }
    
    if (plantDisease)
    {
        plantCounter++;
        
        if (plantCounter > INFECT_TIME)
            plantCounter = INFECT_TIME;
        
        if (plantCounter == INFECT_TIME && onGround)
        {
            with (o29_Game)
                scrSfx(soundDeathByPlant, 80, false, false);
            
            scr29_GrowPlant(true);
            return true;
        }
    }
    
    return false;
}
