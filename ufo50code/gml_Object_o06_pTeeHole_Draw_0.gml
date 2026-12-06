draw_sprite(sprite_index, state, x, y);

if (global.g06_game_state == UnknownEnum.Value_100 && state == 0)
{
    if (global.textboxExists)
        exit;
    
    var _x = x;
    var _y = y;
    
    for (var _i = 0; _i < 4; _i++)
    {
        with (o06_PlayerBall)
            draw_sprite(s06_pTee, _i, lerp(lerp(x, _x + lengthdir_x(clamp(256 * ((720 - tee_lerp) / 720), 16, 128), tee_lerp + (_i * 90)), min(tee_lerp / 50, 1)), _x, max(0, tee_lerp - 700) / 720), lerp(lerp(y, (_y + lengthdir_y(clamp(256 * ((720 - tee_lerp) / 720), 16, 128), tee_lerp + (_i * 90))) - 32, min(tee_lerp / 50, 1)), (_y - 56) + (16 * _i), max(0, tee_lerp - 700) / 720));
    }
}

enum UnknownEnum
{
    Value_100 = 100
}
