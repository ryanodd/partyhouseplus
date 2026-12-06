if (holdDown && ySpeedXtra > 0)
{
    if (global.halfTime)
        draw_sprite(sprite_index, image_index, x, floor(y - (ySpeedXtra * 4)));
}

if (warpIn > 0)
{
    warpIn--;
    
    for (var i = 0; i < 4; i++)
    {
        var _dir = (i * 90) + 45;
        var _x = round(x + lengthdir_x(8 * warpIn, _dir));
        var _y = round(y + lengthdir_y(8 * warpIn, _dir));
        draw_sprite(s38_warp, i, _x, _y);
    }
}

event_inherited();

if (safeLand)
    draw_sprite(s38_SafeLand, 0, xSafeLand, ySafeLand);
