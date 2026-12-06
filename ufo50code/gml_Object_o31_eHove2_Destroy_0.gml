for (var i = 0; i < 6; i++)
{
    if (instance_exists(orb[i]))
    {
        orb[i].state = 1;
        orb[i].t = ((i % 3) + 1) * 5;
    }
}
