if (state == 50)
{
    if (t++ >= 120)
    {
        t = 0;
        depth = 0;
        image_index = 1;
        image_speed = 0.25;
        state = 1;
    }
}

if (state == 0)
{
    if (t++ >= 90)
    {
        t = 0;
        image_index = 1;
        image_speed = 0.25;
        state++;
    }
}
else if (state == 1)
{
    if (floor(image_index) == 0 || floor(image_index) == 4)
    {
        image_index = 0;
        image_speed = 0;
        state = 0;
    }
}
