if (state == 0)
{
    ysp += 0.1;
    var _ground = scrMovGrav(ysp);
    
    if (_ground)
    {
        if (ysp > 0.5)
            ysp *= -0.7;
        else
            state++;
    }
}

t++;

if (t == 240)
{
    image_speed = 1/3;
}
else if (t >= 300)
{
    with (o24_Mas)
        scrSfx(soundBigBomb, 55);
    
    for (var i = 0; i < 8; i++)
    {
        var _bdir = i * 45;
        var _xb = x + lengthdir_x(12, _bdir);
        var _yb = y + lengthdir_y(12, _bdir);
        var _bul = instance_create(_xb, _yb, o24_eBullet2);
        _bul.direction = _bdir;
        _bul.speed = 1.5;
        _bul.image_index = (i % 2) * 2;
    }
    
    instance_destroy();
}
