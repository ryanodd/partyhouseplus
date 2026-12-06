if (z > 0)
{
    if (z < 12)
    {
        if (tFlick++ == 4)
            tFlick = 0;
    }
}
else
{
    tFlick = 0;
}

scr08_spriteSel();
scr08_perspective();
