if (!active)
    exit;

if (tDamageBlink)
    exit;

draw_self();

if (bonusDraw)
{
    draw_sprite(s44_Resources, 1, x - 8, y - 8);
    draw_text(x, y - 8, bonusValue);
}
