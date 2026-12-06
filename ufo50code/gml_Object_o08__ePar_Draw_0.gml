if (invincible)
{
    draw_sprite(sprite_index, image_index, xP, yP);
    exit;
}

if (dFlash == 0)
{
    if (tFlick == 4)
        scrSpriteColored(sprite_index, image_index, xP, yP, image_xscale, image_yscale, global.palette[15]);
    else
        draw_sprite_ext(sprite_index, image_index, xP, yP, image_xscale, image_yscale, 0, c_white, 1);
}
else
{
    dFlash--;
}
