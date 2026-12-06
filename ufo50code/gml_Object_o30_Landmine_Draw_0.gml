var yOffset = max(0, justPlaced - 8);
draw_sprite(sprite_index, image_index, x, y - yOffset);

if (MINE_LURE)
{
    var frame = floor(auraTimer / 6) % 6;
    draw_sprite(s30_LandmineLure, frame, x, y - yOffset);
}
