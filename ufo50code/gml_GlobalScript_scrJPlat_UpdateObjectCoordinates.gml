function scrJPlat_UpdateObjectCoordinates()
{
    if (onGround)
    {
        carrierPlatform = collision_rectangle(bbox_left, bbox_bottom + 1 + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + 1 + ADDITIONAL_HEIGHT, oJPlat__ObjectJT, false, true);
        
        if (!instance_exists(carrierPlatform))
            carrierPlatform = collision_rectangle(bbox_left, bbox_bottom + 1 + ADDITIONAL_HEIGHT, bbox_right, bbox_bottom + 1 + ADDITIONAL_HEIGHT, oJPlat__Object, false, true);
        
        if (instance_exists(carrierPlatform) && deltaX == 0)
        {
            if (carrierX > 0 && carrierPlatform.CARRIES_PASSENGERS && !touchRight && !touchLeft)
            {
                var decimal = carrierPlatform.aX - floor(carrierPlatform.aX);
                aX = floor(aX) + decimal;
            }
            else if (carrierX < 0 && carrierPlatform.CARRIES_PASSENGERS && !touchRight && !touchLeft)
            {
                var decimal = carrierPlatform.aX - ceil(carrierPlatform.aX);
                aX = ceil(aX) + decimal;
            }
        }
    }
    
    x = round(aX);
    y = round(aY);
    return true;
}
