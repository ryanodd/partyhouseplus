if (instance_exists(oGame))
{
    if (oGame.fadeIn || oGame.fadeOut)
        exit;
}

if (kill && killDelay == 0 && !instance_exists(o12_BattleFX))
{
    if (top == 0)
        draw_sprite_part(sprite_index, type, 0, top, sprite_width, sprite_height - top, x, y + top);
    else
        draw_sprite_part(sprite_index, type, 0, top, sprite_width, sprite_height - top, (x + rand(0, 2)) - rand(0, 2), (y + top + rand(0, 1)) - rand(0, 1));
}
else if (stepForwardCount > 0 && !instance_exists(o12_BattleFX))
{
    draw_sprite(sprite_index, type, x - 16, y);
}
else if (shakeCount > 0 && !instance_exists(o12_BattleFX))
{
    draw_sprite(sprite_index, type, (x + rand(0, 2)) - rand(0, 2), (y + rand(0, 1)) - rand(0, 1));
}
else
{
    draw_sprite(sprite_index, type, x, y);
}

if (o12__Game.debugOn)
    draw_text(x, y - 16, string(hp));
