function scr29_GrowPlant(arg0)
{
    var roundedX = round((x - 8) / 16) * 16;
    var roundedY = round((y - 8) / 8) * 8;
    
    if (instance_position(roundedX + 8, bboxBottom() + 1, oJPlat____Floor) && !collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o29_Elevator, false, false))
    {
        if (!position_meeting(roundedX + 8, roundedY + 8, o29_PlantBody))
        {
            if (arg0)
            {
                var plant = instance_create(roundedX, roundedY, o29_PlantBody);
                
                with (plant)
                    growCounter = 5;
            }
            else
            {
                instance_create(roundedX, roundedY, o29_Plant);
            }
            
            return true;
        }
    }
    
    return false;
}
