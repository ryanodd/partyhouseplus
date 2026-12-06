if (!scrTransitionDone())
    exit;

if (o10_Game.spawnBosses)
    exit;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (sprite_index == s10_Octo || image_index < 3)
{
    draw_sprite_part_ext(s10_OctoTentacle, 0, 16, 0, 48, 16, x + 12, y + ((16 * image_yscale) + (8 * sign((((200 + current_time) div 400) % 2) - 0.5) * image_yscale)), 1, -sign((((200 + current_time) div 400) % 2) - 0.5) * image_yscale, global.palette[16], 1);
    draw_sprite_part_ext(s10_OctoTentacle, 0, 16, 0, 48, 16, x - 12, y + ((16 * image_yscale) + (8 * -sign((((200 + current_time) div 400) % 2) - 0.5) * image_yscale)), -1, sign((((200 + current_time) div 400) % 2) - 0.5) * image_yscale, global.palette[16], 1);
}

if (blink > 0)
{
    if (blinkToggle)
    {
    }
    else
    {
        draw_self();
    }
}
else
{
    draw_self();
}

if (sprite_index == s10_Octo || image_index < 3)
{
    draw_sprite_part_ext(s10_OctoTentacle, 0, 16, 0, 48, 16, round(x) + 10, y + ((16 * image_yscale) + (6 * -sign(((current_time div 400) % 2) - 0.5) * image_yscale)), 1, sign(((current_time div 400) % 2) - 0.5) * image_yscale, c_white, 1);
    draw_sprite_part_ext(s10_OctoTentacle, 0, 16, 0, 48, 16, round(x) - 10, y + ((16 * image_yscale) + (6 * sign(((current_time div 400) % 2) - 0.5) * image_yscale)), -1, -sign(((current_time div 400) % 2) - 0.5) * image_yscale, c_white, 1);
}

if (shotCount < 20 && state == 1)
{
    if ((moveCount % 2) == 0)
        draw_sprite(s10_fxCharge, 0, x + (image_xscale * 8), y + (image_yscale * 12));
}
