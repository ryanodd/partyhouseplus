for (var i = 0; i < 9; i++)
{
    if (instance_exists(body[i]))
    {
        body[i].state = 1;
        body[i].t = 3 * (i + 1);
    }
}
