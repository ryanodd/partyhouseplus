with (o37_Game)
{
    if (state == 1)
        exit;
}

if (sprite_index != s37_eDarkPilot)
{
    draw_self();
}
else if (blink > 0)
{
    if (blinkToggle)
        scrSpriteColored(sprite_index, (dir * 2) + walkAnimToggle, x, y, image_xscale, image_yscale, 16777215);
    else
        draw_sprite(sprite_index, (dir * 2) + walkAnimToggle, x, y);
}
else
{
    draw_sprite(sprite_index, (dir * 2) + walkAnimToggle, x, y);
}
