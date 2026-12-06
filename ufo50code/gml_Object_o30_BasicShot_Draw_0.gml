if (SHOOT_PUSH > 1.5)
{
    draw_sprite(s30_ShotPush, 0, x - (1.2 * deltaX), y - (1.2 * deltaY));
    draw_sprite(s30_ShotPush, 1, x - (2 * deltaX), y - (2 * deltaY));
    draw_sprite(s30_ShotPush, 2, x - (2.4 * deltaX), y - (2.4 * deltaY));
}

draw_self();
