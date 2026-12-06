if (!verify(o05_Game))
    exit;

if (type == PIECE_BOSS)
    draw_sprite(sprite_index, 0, x, y);

var yOff = 0;

if (tPlaceFx)
    yOff = -ceil(tPlaceFx * 0.5);

if ((tSpawnFx % 10) > 4)
    exit;

if (hp <= 0 && type != PIECE_BOSS)
{
    var gridX = scr05_GetGridX(id);
    var gridY = scr05_GetGridY(id);
    scr05_HighlightTile(gridX, gridY);
}

var flickerSpd = 8;

if (type == PIECE_BOSS && o05_Game.state == STATE_EXPLOSIONS)
    flickerSpd = 4;

scrFlicker(id, -1, flickerSpd, flickerSpd, x, y + yOff, 1, 1, 0);

if ((floor(timer / 8) % 2) == 0)
{
    if (bossHighlight[0][0])
        draw_sprite(s05_TilePreview, 0, x, y);
    
    if (bossHighlight[1][0])
        draw_sprite(s05_TilePreview, 0, x + 24, y);
    
    if (bossHighlight[0][1])
        draw_sprite(s05_TilePreview, 0, x, y + 24);
    
    if (bossHighlight[1][1])
        draw_sprite(s05_TilePreview, 0, x + 24, y + 24);
}

if (type == PIECE_BOSS && image_index < 3)
{
    var holeAbove = scr05_GetPiece(4, 2);
    
    if (verify(holeAbove))
    {
        if (holeAbove.type == PIECE_HOLE)
        {
            draw_set_color(c_black);
            draw_rectangle(x, y, x + 23, y + 15, false);
            draw_set_color(c_white);
        }
    }
    
    holeAbove = scr05_GetPiece(5, 2);
    
    if (verify(holeAbove))
    {
        if (holeAbove.type == PIECE_HOLE)
        {
            draw_set_color(c_black);
            draw_rectangle(x + 24, y, x + 47, y + 15, false);
            draw_set_color(c_white);
        }
    }
}

var predictDamage = 0;

if (bossHighlight[0][0])
    predictDamage++;

if (bossHighlight[1][0])
    predictDamage++;

if (bossHighlight[0][1])
    predictDamage++;

if (bossHighlight[1][1])
    predictDamage++;

if (type == PIECE_BOSS && o05_Game.state != STATE_BOSS_APPEAR)
{
    scrFontDefault();
    draw_text_bg(128, 0, scrString("hp"), 0, 8, 8, false);
    draw_sprite(s05_BossHP, 3, 128, 0);
    
    for (var i = 0; i < o05_Game.BOSS_HEALTH; i++)
        draw_sprite(s05_BossHP, 2, 144 + (8 * i), 0);
    
    for (var i = 0; i < max(0, hp); i++)
    {
        draw_sprite(s05_BossHP, 0, 144 + (8 * i), 0);
        
        if (i >= (max(0, hp) - predictDamage))
            draw_sprite(s05_BossHP, 1, 144 + (8 * i), 0);
    }
}

if (type == PIECE_HOLE)
{
    var holeAbove = scr05_GetPiece(scr05_GetGridX(id), scr05_GetGridY(id) - 1);
    
    if (verify(holeAbove))
    {
        if (holeAbove.type == PIECE_HOLE || holeAbove.type == PIECE_BOSS)
            scrSpriteColored(sprite_index, 0, x, y, 1, 1, 0);
    }
}
