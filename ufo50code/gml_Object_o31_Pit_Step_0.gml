if (!init)
{
    if (instance_place(x, y - 1, o31_Pit))
        image_index = 2;
    else if (instance_place(x - 1, y, o31_Pit))
        image_index = 0;
    else
        image_index = 1;
    
    init = true;
}
