image_speed = 0;
depth = 1000;

if (place_meeting(x, y + 16, obj_floor))
{
    if (place_meeting(x, y - 16, obj_floor))
    {
        image_index = 5;
        
        if (!place_meeting(x - 16, y, obj_floor))
            image_index -= 1;
        
        if (!place_meeting(x + 16, y, obj_floor))
            image_index += 1;
    }
    else
    {
        image_index = 2;
        
        if (!place_meeting(x - 16, y, obj_floor))
            image_index -= 1;
        
        if (!place_meeting(x + 16, y, obj_floor))
            image_index += 1;
    }
}
else
{
    image_index = 8;
    
    if (!place_meeting(x - 16, y, obj_floor))
        image_index -= 1;
    
    if (!place_meeting(x + 16, y, obj_floor))
        image_index += 1;
}
