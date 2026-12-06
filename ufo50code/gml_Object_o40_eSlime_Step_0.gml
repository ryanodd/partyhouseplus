if (t < 15)
{
    t++;
}
else
{
    t = 0;
    image_index++;
    
    if ((!instance_position(x + (9 * face), y + 8, oBlockPar) && !instance_position(x + (9 * face), y + 8, oCliff)) || instance_place(x + (8 * face), y, oBlockPar))
        face = -face;
    
    x += (4 * face);
}
