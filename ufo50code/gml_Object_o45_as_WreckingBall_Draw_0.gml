if (verify(o45__Game) && o45__Game.state != 1)
    exit;

if (show)
{
    draw_self();
    
    for (var i = 1; i < 8; i++)
        draw_sprite(sprite_index, 1, x - (lengthdir_x(208 * (i / 8), swing_time) * swing_direction), y - abs(lengthdir_y(208 * (i / 8), swing_time)));
}

if (swing_active < 180 && swing_active > 0)
{
    if (((swing_active div 8) % 2) == 0)
        draw_sprite(s45_as_WreckingBallWarning, 0, xstart, ystart);
    else
        scrSpriteColored(s45_as_WreckingBallWarning, 0, xstart, ystart, 1, 1, global.palette[2]);
}
