if (isVortexed)
{
    if (verify(target))
    {
        xDiff = target.x - x;
        yDiff = target.y - y - 8;
    }
    
    for (i = 1; i < 4; i++)
        draw_sprite(s43_VortexTrail, scrIRandomRange(0, 1), x + (((i * 2) / 10) * xDiff), (y + (((i * 2) / 10) * yDiff)) - 8);
}

scrSpriteColored(sprite_index, image_index, x, y + 2, 1, 1, 0);
draw_sprite(sprite_index, image_index, x, y - 12);
