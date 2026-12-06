with (o31_mgPlayer)
{
    if (z < 0)
    {
        if (!(revive && (tRevive < 90 || (tRevive % 6) < 2)))
            scr31_mgDraw(z, 8, -4, 1);
    }
}

with (o31_mgCoin)
{
    if (state == 0)
        scr31_mgDraw(z, 0, 0, 1);
}

with (o31_mgUfo)
{
    if (!helper)
        scr31_mgDraw(z, 0, 0, 1);
    else
        scr31_mgDraw(z, 0, 0, 2);
}
