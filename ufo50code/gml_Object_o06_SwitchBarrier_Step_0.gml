if (changing)
{
    var _onTierPrev = floor(onTier);
    
    if (point_distance(oCamera.x, oCamera.y, x + 8, y + 16) <= 1)
    {
        if (floor(onTier) <= onTierPrev)
        {
            onTier += 0.1;
            cam_hold = 30;
        }
        
        if (floor(onTier) > onTierPrev)
        {
            cam_hold--;
            
            if (cam_hold <= 0)
            {
                changing = false;
                onTierPrev++;
                onTier = onTierPrev;
                
                if (onTier == 3)
                    instance_destroy();
            }
        }
    }
    
    if (floor(onTier) != _onTierPrev)
        scrSfx(sfx_crash00, 60);
}

if (onTier == 3)
    image_index = 3 + (round(current_time / 100) % 2);
else
    image_index = floor(onTier);
