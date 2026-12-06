if (scr07_CheckDrawOkay())
    exit;

if (blink > 0 && blinkToggle)
{
}
else
{
    draw_sprite(sprite_index, image_index, x + hshake, y + vshake);
}

hshake = approach(-hshake, 0, 0.1);
vshake = approach(-vshake, 0, 0.1);
