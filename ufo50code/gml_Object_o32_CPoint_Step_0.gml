if (active == 2)
{
    if (t++ == 20)
    {
        t = 0;
        active = 3;
    }
}
else if (active == 3)
{
    if (t++ == 20)
    {
        t = 0;
        active = 0;
    }
}

if (instance_exists(o32_Mas))
{
    if (num == 0 && o32_Mas.returnToBase && !o32_Mas.endTrig)
        active = 1;
}
