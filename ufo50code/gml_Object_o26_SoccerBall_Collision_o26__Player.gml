if (visible && o26__Game.state == 0 && other.visible && speed < 2 && other.ball == -4 && !other.kicking && !other.dead)
{
    with (o26__Game)
        scrSfx(soundPlayerGetBall, 40);
    
    player = other.id;
    
    if (other.faceLeft)
    {
        faceLeft = true;
        x = player.x - 8;
    }
    else
    {
        faceLeft = false;
        x = player.x + 8;
    }
    
    y = player.y + 8;
    var _fxDir = scrIRandomRange(0, 11) * 30;
    
    for (var i = 0; i < 3; i++)
    {
        var _fxDirPart = _fxDir + (120 * i);
        var _x = x + lengthdir_x(10, _fxDirPart);
        var _y = y + lengthdir_y(10, _fxDirPart);
        var _fx = scrFX(sFX_StarRotate, 1/3, _x, _y);
        _fx.image_index = 5;
        _fx.direction = _fxDirPart;
        _fx.speed = 0.25;
    }
    
    player.ball = id;
    visible = false;
}
