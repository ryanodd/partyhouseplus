if (active)
{
    if (!instance_place(x, y, o15_PlatCloud))
    {
        alarm[0] = 240;
        active = false;
    }
}
