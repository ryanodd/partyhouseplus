if (t < 10)
{
    t++;
}
else
{
    t = 0;
    image_index++;
    
    if ((!instance_position(x + (17 * face), y + 16, oBlockPar) && !instance_position(x + (17 * face), y + 16, oCliff)) || instance_place(x + (3 * face), y, oBlockPar))
        face = -face;
    
    x += (4 * face);
}
