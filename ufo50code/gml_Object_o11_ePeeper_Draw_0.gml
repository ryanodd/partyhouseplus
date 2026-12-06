if (!active)
    exit;

draw_self();

if (state == 1)
{
    if (t > 20)
        draw_sprite(s11_Bullet01, (t % 20) * 0.2, x, y + 8);
}
