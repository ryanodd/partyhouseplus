if (instance_exists(owner))
{
    var _offset = 16 * owner.faceDir;
    
    for (var _a = 0; _a < 8; _a++)
        draw_sprite(sprite_index, 0, lerp(owner.x + _offset, x, _a / 8), lerp(owner.y, y, _a / 8));
}

draw_self();
