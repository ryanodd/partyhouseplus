var img = 0;

if (numGroups > 0 && tBlink > 5)
    img = 1;

draw_sprite(sprite_index, img, x, y);
