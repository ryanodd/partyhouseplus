if (o45__Game.modeTransition != 0)
    exit;

if (won == 1)
{
    draw_sprite(sprite_index, 3, x, y);
}
else if (won <= -1)
{
    if (!active)
        draw_sprite(sprite_index, 4, x, y);
    else
        draw_sprite(sprite_index, 4 + ((current_time div 100) % 4), x, y);
}
else if (!active)
{
    draw_sprite(sprite_index, 2, x, y);
}
else if (instance_exists(oTextBox) || o45__Game.substate != 1000)
{
    draw_sprite(sprite_index, 8, x, y);
}
else
{
    draw_self();
}
