if (dFlash > 0)
{
    if ((dFlash % 3) > 1)
    {
        draw_self();
    }
    else
    {
        with (myLock)
        {
            var _c = 0;
            draw_rectangle_color(x, y, x + 15, y + 15, _c, _c, _c, _c, false);
        }
    }
    
    dFlash--;
}
else
{
    draw_self();
}
