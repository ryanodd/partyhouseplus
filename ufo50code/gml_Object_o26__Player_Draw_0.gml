var _face = 1;

if (faceLeft)
    _face = -1;

if ((invincibility % 8) < 4)
    draw_sprite_ext(sprite_index, image_index, x, y, _face, 1, 0, c_white, 1);

if (verify(ball))
{
    var _xBall = x + 8;
    
    if (faceLeft)
        _xBall = x - 8;
    
    var _yBall = y + 8;
    draw_sprite(s26_SoccerBall, 0, _xBall, _yBall);
}
