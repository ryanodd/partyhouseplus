if (!init)
    exit;

var _iPlatform = 1;
var _iTopCap = 6;
var _iBottomCap = 10;

if (inHub)
{
    switch (clearStatus)
    {
        case UnknownEnum.Value_0:
            _iPlatform = 2;
            _iTopCap = 7;
            break;
        
        case UnknownEnum.Value_1:
            _iPlatform = 3;
            _iTopCap = 8;
            break;
        
        case UnknownEnum.Value_2:
            _iPlatform = 4;
            _iTopCap = 9;
            _iBottomCap = 11;
            break;
    }
}

if (arena)
{
    _iTopCap += 5;
    _iBottomCap = 14;
}

if (dest == 999)
{
    _iPlatform = 4;
    _iTopCap = 9;
    _iBottomCap = 11;
    draw_sprite(s16_CapsuleGod, 0, x - 80, y - 96);
}

draw_sprite(sprite_index, 5, x, y - 32);

if (state != STATE_IDLE || tBlink <= 2)
    _iPlatform = 0;

draw_sprite(sprite_index, _iPlatform, x, y);

if (flash)
{
    var _img = 0;
    
    if (arena)
        _img = 1;
    
    draw_sprite(s16_CapsulePadFlash, _img, x, y - 32);
}
else
{
    draw_sprite(sprite_index, _iTopCap, x, yy[0]);
    draw_sprite(sprite_index, _iBottomCap, x, yy[1]);
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
