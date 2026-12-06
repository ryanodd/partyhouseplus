if (revive)
{
    if (tRevive < 90 || (tRevive % 6) < 2)
        exit;
}

if (xface == 1)
    scr31_mgDraw(z, 8, -4 + yStack, 0);
else
    scr31_mgDraw(z, 24, -4 + yStack, 0);
