function scr29_SwimInit()
{
    var waterObj = instance_place(x, y, o29__Water);
    inWater = false;
    
    if (instance_exists(waterObj))
    {
        if (waterObj.image_yscale > 0)
            inWater = true;
    }
    
    bubbleTimer = 0;
    drownTimer = 0;
}
