if (!scrOnScreenEx(16))
    exit;

if (state == -1)
{
    if (instance_exists(o46_Mas))
    {
        if (o46_Mas.camMode == 0)
        {
            t = scrIRandomRange(120, 360);
            toast = instance_create(x + 8, y + 8, o46_Toast);
            state = 0;
        }
    }
}
else if (state == 0)
{
    if (!instance_exists(toast))
    {
        if (t > 0)
        {
            t--;
        }
        else
        {
            toast = instance_create(x + 8, y + 8, o46_Toast);
            t = scrIRandomRange(120, 360);
        }
    }
}
