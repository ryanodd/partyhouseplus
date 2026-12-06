if (!init)
{
    if (image_yscale > image_xscale)
        mode = MODE_VERTICAL;
    
    if (mode == MODE_HORIZONTAL)
        capacity = image_xscale - 1;
    else if (mode == MODE_VERTICAL)
        capacity = image_yscale - 1;
    
    init = true;
}

event_inherited();
