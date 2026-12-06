if (type == PIECE_DETONATOR)
{
    draw_sprite(s05_TilePreview2, 0, x, y);
    scrSetFont(global.fontDefault);
    draw_set_color(c_white);
    draw_text_bg_centered(56, y - 28, scrStringExt("det_instructions_1", 0, 10, 4), 0, 8, 8, true);
    draw_text_bg_centered(56, y + 36, scrStringExt("det_instructions_2", 0, 10, 4), 0, 8, 8, true);
}
else if (type == PIECE_BOMB)
{
    for (var j = 0; j < 3; j++)
    {
        for (var i = 0; i < 3; i++)
        {
            if (i != 1 || j != 1)
                draw_sprite(s05_TilePreview2, 0, (x - 16) + (i * 16), (y - 16) + (j * 16));
        }
    }
}
else if (type == PIECE_PLUS)
{
    draw_sprite(s05_TilePreview2, 0, x, y - 16);
    draw_sprite(s05_TilePreview2, 0, x - 16, y);
    draw_sprite(s05_TilePreview2, 0, x + 16, y);
    draw_sprite(s05_TilePreview2, 0, x, y + 16);
}
else if (type == PIECE_CROSS)
{
    draw_sprite(s05_TilePreview2, 0, x - 16, y - 16);
    draw_sprite(s05_TilePreview2, 0, x + 16, y - 16);
    draw_sprite(s05_TilePreview2, 0, x - 16, y + 16);
    draw_sprite(s05_TilePreview2, 0, x + 16, y + 16);
}
else if (type == PIECE_TOAD)
{
    draw_sprite(s05_TilePreview2, 0, x, y - 32);
    draw_sprite(s05_TilePreview2, 0, x - 32, y);
    draw_sprite(s05_TilePreview2, 0, x + 32, y);
    draw_sprite(s05_TilePreview2, 0, x, y + 32);
}
else if (type == PIECE_STRAWMAN_D)
{
    draw_sprite(s05_TilePreview2, 0, x, y + 16);
    draw_sprite(s05_TilePreview2, 0, x - 16, y + 16);
    draw_sprite(s05_TilePreview2, 0, x + 16, y + 16);
}
else if (type == PIECE_STRAWMAN_L)
{
    draw_sprite(s05_TilePreview2, 0, x - 16, y);
    draw_sprite(s05_TilePreview2, 0, x - 16, y - 16);
    draw_sprite(s05_TilePreview2, 0, x - 16, y + 16);
}
else if (type == PIECE_STRAWMAN_U)
{
    draw_sprite(s05_TilePreview2, 0, x, y - 16);
    draw_sprite(s05_TilePreview2, 0, x - 16, y - 16);
    draw_sprite(s05_TilePreview2, 0, x + 16, y - 16);
}
else if (type == PIECE_STRAWMAN_R)
{
    draw_sprite(s05_TilePreview2, 0, x + 16, y);
    draw_sprite(s05_TilePreview2, 0, x + 16, y - 16);
    draw_sprite(s05_TilePreview2, 0, x + 16, y + 16);
}
else if (type == PIECE_SNAKE_H)
{
    draw_sprite(s05_TilePreview2, 0, x - 16, y);
    draw_sprite(s05_TilePreview2, 0, x + 16, y);
}
else if (type == PIECE_SNAKE_V)
{
    draw_sprite(s05_TilePreview2, 0, x, y - 16);
    draw_sprite(s05_TilePreview2, 0, x, y + 16);
}
else if (type == PIECE_CANNON_D)
{
    for (var i = 1; i < 3; i++)
        draw_sprite(s05_TilePreview2, 0, x, y + (16 * i));
}
else if (type == PIECE_CANNON_L)
{
    for (var i = 1; i < 3; i++)
        draw_sprite(s05_TilePreview2, 0, x - (16 * i), y);
}
else if (type == PIECE_CANNON_U)
{
    for (var i = 1; i < 3; i++)
        draw_sprite(s05_TilePreview2, 0, x, y - (16 * i));
}
else if (type == PIECE_CANNON_R)
{
    for (var i = 1; i < 3; i++)
        draw_sprite(s05_TilePreview2, 0, x + (16 * i), y);
}
else if (type == PIECE_ROCKET || type == PIECE_ROCKET_ALT)
{
    scrSetFont(global.fontDefault);
    draw_set_color(c_white);
    draw_text_bg_centered(56, y - 28, scrStringExt("rocket_instructions_1", 0, 10, 4), 0, 8, 8, true);
    draw_text_bg_centered(56, y + 36, scrStringExt("rocket_instructions_2", 0, 10, 4), 0, 8, 8, true);
}
else if (type == PIECE_ROCKET_PAD || type == PIECE_ROCKET_PAD_ALT)
{
    for (var j = 0; j < 3; j++)
    {
        for (var i = 0; i < 3; i++)
        {
            if (i != 1 || j != 1)
                draw_sprite(s05_TilePreview2, 0, (x - 16) + (i * 16), (y - 16) + (j * 16));
        }
    }
    
    scrSetFont(global.fontDefault);
    draw_set_color(c_white);
    draw_text_bg_centered(56, y - 28, scrStringExt("target_instructions_1", 0, 10, 4), 0, 8, 8, true);
    draw_text_bg_centered(56, y + 36, scrStringExt("target_instructions_2", 0, 10, 4), 0, 8, 8, true);
}

sprite_index = scr05_GetPieceSprite(type);
draw_sprite(sprite_index, image_index, x - 4, y - 4);
