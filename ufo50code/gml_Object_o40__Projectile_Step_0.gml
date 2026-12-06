if (type == 0)
{
    if (place_meeting(x, y, oBlockPar))
        instance_destroy();
}
else if (type == 1)
{
    speed -= (face * 0.06);
    
    if (verify(dad))
    {
        if (place_meeting(x, y, dad))
        {
            dad.image_index = 0;
            dad.state = 0;
            instance_destroy();
            exit;
        }
    }
}
else if (type == 2)
{
    y += 2;
    
    if (place_meeting(x, y, oBlockPar))
        instance_destroy();
}
