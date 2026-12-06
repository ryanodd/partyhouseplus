if (!init)
{
    var _x = scrQuantize(x, 384, 1);
    
    with (o03_TeleA)
    {
        if (x >= _x && x < (_x + 384) && id != other.id && type == other.type)
            other.oTel = id;
    }
    
    init = true;
}

if (!active)
{
    if (t++ >= 120)
    {
        t = 0;
        active = true;
    }
}
