if (t++ >= 13)
{
    t = 0;
    
    if (img2 == 0)
        img2 = 1;
    else
        img2 = 0;
    
    image_index = img + img2;
    
    if (step++ >= 7)
        instance_destroy();
}
