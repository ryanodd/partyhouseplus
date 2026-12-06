if (dFlash > 0)
{
    dFlash--;
    exit;
}

if (!drawSprite)
    exit;

draw_sprite_ext(sprite_index, image_index, round(x), round(y), face, 1, 0, c_white, 1);
