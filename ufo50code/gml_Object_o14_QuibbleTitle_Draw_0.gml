if (tripCount)
{
    var fallSprite = s14_qFall;
    
    if (z == 0)
        draw_sprite(fallSprite, 1, x, y + z);
    else
        draw_sprite(fallSprite, 0, x, y + z);
}
else if (speed == 0)
{
    draw_sprite(sprite_index, 0, x, y);
}
else
{
    draw_self();
}
