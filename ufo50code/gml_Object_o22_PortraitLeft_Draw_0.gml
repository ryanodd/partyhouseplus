if (scrOnScreenEx(16))
{
    if (o22_Game.numPlayers == 4 && o22_Game.state == 1000)
    {
        var _v = val;
        
        with (o22_HandRight)
            _v = sel;
        
        draw_sprite_part(sprite_index, _v, 0, 0, 92, 128, x - 36, y - 64);
        draw_sprite_ext(sprite_index, val, x - 40, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
    else
    {
        draw_sprite_ext(sprite_index, val, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
}
