if (hit)
{
    draw_sprite(sprite_index, image_index, x, y + 2);
    hit = false;
    exit;
}

draw_self();
