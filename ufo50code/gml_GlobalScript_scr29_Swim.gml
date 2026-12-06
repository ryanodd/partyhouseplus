function scr29_Swim()
{
    var waterHere = false;
    var waterObj = instance_place(x, y, o29__Water);
    
    if (instance_exists(waterObj))
    {
        if (waterObj.image_yscale > 0)
            waterHere = true;
    }
    
    if (!inWater && waterHere)
    {
        with (o29_Game)
            scrSfx(soundWaterSplash, 50, false, false);
        
        inWater = true;
        scr29_Shrapnel(s29_WaterDrop, x, y, 1.5, -2, 0.75, -2);
        bubbleTimer = 0;
        deltaY = 0;
    }
    
    if (inWater)
    {
        scr29_WaterPhysics();
        bubbleTimer++;
        
        if ((bubbleTimer % 8) == 0 && (deltaX != 0 || deltaY != 0))
        {
            var bubble = scrFX(s29_Bubble, 0.2, x, y);
            
            with (bubble)
            {
                depth = 100;
                
                if (!instance_place(x, y, o29__Water))
                    instance_destroy();
            }
        }
    }
    
    if (inWater && !waterHere)
    {
        inWater = false;
        scrJPlat_RestorePhysics(id);
    }
}
