if (t < 520 || (t % 6) >= 3)
{
    for (var i = 0; i < 3; i++)
    {
        with (witem[i])
        {
            if (type != "SCORE")
                draw_self();
        }
    }
    
    for (var i = 0; i < 3; i++)
    {
        with (witem[i])
        {
            if (type == "SCORE")
                draw_self();
        }
    }
}
