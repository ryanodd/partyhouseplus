if (!init)
    exit;

if (state == 20)
    exit;

if (type == "EGG")
{
    if (step < 10)
    {
        draw_sprite(sprite_index, image_index, x + dist, y);
    }
    else
    {
        draw_sprite(sprite_index, 2, round(x - xoff), round(y + yoff));
        draw_sprite(sprite_index, 3, round(x + xoff), round(y + yoff));
    }
    
    exit;
}

if (t < (tMax - 60) || (t % 6) >= 3)
    draw_sprite_ext(sprite_index, image_index, x, y, face, 1, 0, c_white, 1);
