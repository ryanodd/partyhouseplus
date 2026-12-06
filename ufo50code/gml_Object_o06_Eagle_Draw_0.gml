with (o06_zPlayer)
{
    if (y < other.y)
        other.depth = o06_PlayerBall.depth - 1;
    else
        other.depth = o06_PlayerBall.depth + 1;
}

if ((z % 8) == 0 || z < 24)
    draw_sprite(s06_Shadow, 0, x, y);

draw_sprite(sprite_index, -1, x, y - 2 - z);
