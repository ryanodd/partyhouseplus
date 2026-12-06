if (tBlink > 0)
    exit;

draw_sprite(sprite_index, 0, x, y);

if (type == 2 && editNo)
    draw_sprite(s18_FlowersNo, 0, x, y);
else if (type == 3 && editNo)
    draw_sprite(s18_FountainNo, 0, x, y);
else if (editNo)
    draw_sprite(s18_TileNo, 0, x, y);
