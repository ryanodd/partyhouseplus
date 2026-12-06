if (instance_exists(oGame))
{
    if (oGame.fadeIn || oGame.fadeOut)
        exit;
}

draw_sprite(sprite_index, image_index, x, y);
