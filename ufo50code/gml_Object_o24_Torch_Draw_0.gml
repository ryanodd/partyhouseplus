draw_self();

if (tShoot >= 270 && (tShoot % 4) < 2)
{
    if (mode == 0)
        draw_sprite(s24_eFlameshot, 0, x + 8, y);
    else
        draw_sprite(s24_eFlameshotB, 0, x + 8, y);
}
