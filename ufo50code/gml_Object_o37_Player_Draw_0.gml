if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

var img = image_index;

if ((xVel == 0 && yVel == 0) || instance_exists(oTextBox))
    img = 0;

if (blink > 0)
{
    if (blinkToggle)
        scrSpriteColored(sprite_index, img, x, y, image_xscale, image_yscale, 16777215);
    else
        draw_sprite_ext(sprite_index, img, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_sprite_ext(sprite_index, img, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
