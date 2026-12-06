if (!operational)
    exit;

if (!init)
{
    image_index = dir / 90;
    init = true;
}

if (spin != 0)
{
    if (t++ == 30)
    {
        t = 0;
        dir -= (90 * spin);
        dir = scrWrap(dir, 360);
        image_index = dir / 90;
    }
}
