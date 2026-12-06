if (!scrTransitionDone())
    exit;

if (o10_Game.spawnBosses)
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (blink > 0)
{
    if (blinkToggle)
    {
    }
    else
    {
        draw_sprite_ext(sprite_index, image_index, x, y + shake, image_xscale, image_yscale, image_angle, c_white, 1);
    }
}
else
{
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1);
}

shake = approach(-shake, 0, 1);
