if (instance_exists(oGame))
{
    if (oGame.fadeIn || oGame.fadeOut)
        exit;
}

if (open)
    draw_sprite(sprite_index, 1, x, y);
else
    draw_sprite(sprite_index, 0, x, y);
