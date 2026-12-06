if (state == 1)
{
    if (!spin)
    {
        if (t-- <= 0)
        {
            t = scrChoose(60, 80, 100);
            image_index = 1;
            image_speed = 1/3;
            spin = true;
        }
    }
    else if (floor(image_index) == 0 || floor(image_index) == 6)
    {
        image_index = 0;
        image_speed = 0;
        spin = false;
    }
}
else if (state == 2)
{
    if (t-- <= 0)
        instance_destroy();
}
