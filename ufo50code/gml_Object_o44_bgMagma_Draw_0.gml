for (var i = 0; i < tileCount; i++)
{
    var tx = (iTile[i] % 5) * 16;
    var ty = (iTile[i] div 5) * 16;
    draw_sprite_part(sprite_index, image_index, tx, ty, 16, 16, xv + (xTile[i] * 16), yv + (yTile[i] * 16));
}
