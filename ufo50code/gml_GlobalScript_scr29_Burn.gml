function scr29_Burn(arg0)
{
    BURN_TIME = arg0;
    
    if (!onFire && instance_place(x, y, o29__Fire) && !instance_place(x, y, o29__Water))
    {
        with (o29_Game)
            scrSfx(soundCatchFire, 40, false, false);
        
        onFire = true;
        burnCounter = 0;
    }
    
    if (onFire && instance_place(x, y, o29__Water))
    {
        onFire = false;
        burnCounter = 0;
        
        with (o29_FlameFX)
        {
            if (owner == other.id)
                instance_destroy();
        }
    }
    
    if (onFire)
    {
        burnCounter++;
        
        if ((burnCounter % 5) == 0)
        {
            var xOffset = scrIRandomRange(bbox_left - x, bboxRight() - x);
            var yOffset = scrIRandomRange(bbox_top - y - 2, bboxBottom() - y - 2);
            var flame = instance_create(x + xOffset, y + yOffset, o29_FlameFX);
            
            if (instance_exists(flame))
            {
                flame.owner = id;
                flame.xOffset = xOffset;
                flame.yOffset = yOffset;
            }
        }
        
        if (burnCounter >= BURN_TIME)
            return true;
        else
            return false;
    }
    
    return false;
}
