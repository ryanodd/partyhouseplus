var _currGolfer = global.g23_playerGolfer[num];
var _spriteGolfer = spriteGolfer[_currGolfer];
var _overloadWarn = false;

if (state == STATE_SHOT_AIM && tOverload >= 90 && shotChargeFlash > 2)
    _overloadWarn = true;

if (state == STATE_SHOT_AIM)
{
    if (shotCharge > 0)
    {
        var _img = (shotCharge - 0.2) * 4;
        _img = floor(max(_img, 0));
        var _dirAim = 1;
        
        if (aim > 90)
            _dirAim = -1;
        
        var _x = x - (_dirAim * 6);
        var _y = y - 28;
        
        if (!_overloadWarn)
            draw_sprite_ext(_spriteGolfer, _img, _x, _y, _dirAim, 1, 0, c_white, 1);
        else
            scrSpriteColored(_spriteGolfer, _img, _x, _y, _dirAim, 1, global.palette[9]);
    }
}
else if (tPhantom > 0)
{
    var _x = logX[shotCount - 1] - (dirPhantom * 6);
    var _y = logY[shotCount - 1] - 28;
    draw_sprite_ext(_spriteGolfer, 4, _x, _y, dirPhantom, 1, 0, c_white, 1);
}

if (!inWater)
{
    var _ballImg = _currGolfer;
    
    if (flamingBallTimer != -1)
        _ballImg = 7;
    
    if (tTrail > 0)
    {
        for (var i = 2; i > 0; i--)
        {
            if ((i % 2) == global.halfTime)
                draw_sprite(sprite_index, _ballImg, xTrail[i * 2], yTrail[i * 2]);
        }
    }
    
    if (place_meeting(x, y + 1, o23_Sand))
        draw_sprite_part(sprite_index, _ballImg, 0, 0, 12, 8, x - 6, (y - 6) + 2);
    else if (!_overloadWarn)
        draw_sprite(sprite_index, _ballImg, x, y);
    else
        scrSpriteColored(sprite_index, image_index, x, y, 1, 1, global.palette[9]);
}

if (state == STATE_SHOT_AIM)
{
    if (aimInputActive)
    {
        for (var i = 1; i < 4; i++)
        {
            var _dist = 10 * (i * (shotCharge + 1));
            var _x = floor(x + lengthdir_x(_dist, aim));
            var _y = floor(y + lengthdir_y(_dist, aim));
            draw_sprite(s23_Aim, _currGolfer, _x, _y);
        }
    }
}
