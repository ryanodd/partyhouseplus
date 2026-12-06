var xOff = 0;

if (tHit > 0)
    xOff = scrChoose(-1, 1);

if (blink > 0)
{
    if (blinkToggle)
        scrSpriteColored(sprite_index, (dir * 2) + walkAnimToggle, x + xOff, y, image_xscale, image_yscale, 16777215);
    else
        draw_sprite(sprite_index, (dir * 2) + walkAnimToggle, x + xOff, y);
}
else
{
    draw_sprite(sprite_index, (dir * 2) + walkAnimToggle, x + xOff, y);
}
