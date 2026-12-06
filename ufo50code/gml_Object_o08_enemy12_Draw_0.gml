if (drawdly)
    exit;

if (state == 0)
{
    if (global.halfTime)
        exit;
    
    var _x = (xP + xWarp) - x;
    var _y = (yP + yWarp) - y;
    draw_sprite(sprite_index, image_index, _x, _y);
    exit;
}

event_inherited();
