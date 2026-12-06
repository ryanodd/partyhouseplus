if ((tBlink % 5) > 3)
    exit;

if (color == -1)
    draw_sprite(s18_Block5, 0, x, y);
else if (color == -2)
    draw_sprite(s18_BlockBlack, val - 1, x, y);
else if (color == 0)
    draw_sprite(s18_BlockStar, 0, x, y);
else if (color == 1)
    draw_sprite(s18_BlockRed, val - 1, x, y);
else if (color == 10)
    draw_sprite(s18_BlockBlue, val - 1, x, y);
else
    draw_sprite(s18_Block5, 0, x, y);
