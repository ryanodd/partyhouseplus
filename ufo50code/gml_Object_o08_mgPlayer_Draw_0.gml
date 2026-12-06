if (moveType == MOVE_PLATFORMER && hspeed == 0)
{
    draw_sprite(sprite_index, origImageIndex, x, y);
}
else if (moveType == MOVE_FLAP && vspeed < 0)
{
    draw_sprite(sprite_index, image_index + 1, x, y);
}
else if (moveType == MOVE_OBEY)
{
    if (state == 1)
    {
        if (image_index == 1)
            draw_sprite(sprite_index, image_index, x, y - 4);
        else if (image_index == 2)
            draw_sprite(sprite_index, image_index, x, y + 4);
        else if (image_index == 3)
            draw_sprite(sprite_index, image_index, x - 4, y);
        else if (image_index == 4)
            draw_sprite(sprite_index, image_index, x + 4, y);
        else
            draw_self();
    }
    else
    {
        draw_self();
    }
}
else
{
    draw_self();
}

if (moveType == MOVE_POOLBALL || moveType == MOVE_SKATER || moveType == MOVE_WORM || moveType == MOVE_TURRET)
    draw_sprite(s08_mg4x4, 9, x + (cos(degtorad(direction)) * 4), y - (sin(degtorad(direction)) * 4));
