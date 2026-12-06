function scr08_perspective()
{
    var _xp = -255;
    var _yp = -255;
    
    with (o08_Ufo)
    {
        _xp = xRel + (other.x - x);
        _yp = yRel + (other.y - y);
    }
    
    xP = _xp;
    yP = _yp;
    
    if (z != 0)
    {
        var d = (80 - z) / 80;
        d = power(d, 4);
        d = 0.3 + (d * 0.7);
        xP = round(lerp(192, xP, d));
        yP = round(lerp(112, yP, d));
    }
    
    depth = z;
}
