function scr08_enemyShoot()
{
    var _shotType = argument[0];
    var _x = argument[1];
    var _y = argument[2];
    var _z = argument[3];
    var _xAim = argument[4];
    var _yAim = argument[5];
    var _xFX = xP;
    var _yFX = yP;
    
    if (argument_count > 6)
        _xFX = argument[6];
    
    if (argument_count > 7)
        _xFX = argument[7];
    
    var _BULLET = array_create(2);
    _BULLET[0] = o08_eShot01;
    _BULLET[1] = o08_eShot01b;
    
    if (_shotType == 0)
    {
        with (o08_Mas)
            scrSfx(soundEnemyShotDefault, 60);
    }
    else if (_shotType == 1)
    {
        with (o08_Mas)
            scrSfx(soundEnemyShotDual, 60);
    }
    
    var _warn = instance_create(_xAim, _yAim, o08_Warn2);
    var _bul = instance_create(_x, _y, _BULLET[_shotType]);
    
    with (_bul)
    {
        xAim = _xAim;
        yAim = _yAim;
        z = _z;
        warn = _warn;
        speed = point_distance(_x, _y, _xAim, _yAim) / (_z * 1.5);
        direction = point_direction(_x, _y, _xAim, _yAim);
        scr08_perspective();
    }
    
    var _fx = instance_create(_xFX, _yFX, oFx2);
    _fx.sprite_index = sWCircle;
    _fx.image_index = 3;
    _fx.depth = depth - 2;
    return _bul;
}
