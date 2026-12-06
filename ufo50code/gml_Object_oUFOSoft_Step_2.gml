timer++;

if (style == 1)
{
    sprite_index = sUFOSoftEarly;
    
    if ((timer % 8) == 0)
        image_index = min(image_index + 1, image_number - 1);
}
else if (style == 2)
{
    sprite_index = sUFOSoft;
    
    if ((timer % 5) == 0)
        image_index = min(image_index + 1, image_number - 1);
}

if (timer == 120)
    visible = false;
else if (timer == 135)
    instance_destroy();
