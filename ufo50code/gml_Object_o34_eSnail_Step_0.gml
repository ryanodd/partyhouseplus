event_inherited();

if (t < mSpeed)
{
    t++;
}
else
{
    t = 0;
    image_index++;
    
    if (yFace == 1)
    {
        if (instance_position(x + (9 * face), y + 8, oCliff))
            x += (4 * face);
        else
            face = -face;
    }
    else if (instance_position(x + (9 * face), y - 24, oCliff))
    {
        x += (4 * face);
    }
    else
    {
        face = -face;
    }
}
