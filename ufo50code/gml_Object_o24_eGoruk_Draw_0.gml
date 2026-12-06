if (activeState != STATE_FROZEN)
{
    for (var i = 0; i < 6; i++)
    {
        if (verify(node[i]))
        {
            if (node[i].y < y)
            {
                with (node[i])
                    draw_self();
            }
        }
    }
}

event_inherited();

if (activeState != STATE_FROZEN)
{
    for (var i = 0; i < 6; i++)
    {
        if (verify(node[i]))
        {
            if (node[i].y >= y)
            {
                with (node[i])
                    draw_self();
            }
        }
    }
}
