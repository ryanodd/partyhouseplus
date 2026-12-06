if (crying)
{
    timer++;
    
    if ((timer % 10) == 0 && image_index == 6)
        image_index = 2;
    else if ((timer % 10) == 0)
        image_index = 6;
}
else if (selected)
{
    timer++;
    
    if ((timer % 16) == 0)
        image_index++;
    
    if (image_index == 5)
        image_index = 0;
}
else
{
    image_index = 0;
}
