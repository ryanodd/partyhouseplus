if (!active)
    exit;

if (!on)
    exit;

if (t++ == 5)
{
    t = 0;
    
    if (type == 0)
    {
        if (img < 2)
            img++;
        else
            img = 0;
    }
    else if (img < 5)
    {
        img++;
    }
    else
    {
        img = 3;
    }
}

var _ufo = collision_rectangle(x1, y - 5, x2, y + 5, o38_Ufo, 0, 0);

if (verify(_ufo))
{
    if (type == 0)
        _ufo.xSpeedXtra -= 0.15 * face;
    else
        _ufo.xSpeedXtra += 0.15 * face;
    
    with (_ufo)
        xSpeedXtra = clamp(xSpeedXtra, -0.8, 0.8);
}
