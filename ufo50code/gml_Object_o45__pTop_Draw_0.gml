with (o45__Game)
{
    if (modeTransition != 0)
        exit;
}

var xscale = 1;

if (faceLeft)
    xscale = -1;

var img = 0;

if (xVel != 0 || yVel != 0)
    img = image_index;

if (instance_exists(oTextBox))
    img = 0;

if (sprite_index == s45_pTopU || sprite_index == s45_pTopD)
    xscale = 1;

if (blink > 0)
{
    if (!blinkToggle)
        draw_sprite_ext(sprite_index, img, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_sprite_ext(sprite_index, img, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
}
