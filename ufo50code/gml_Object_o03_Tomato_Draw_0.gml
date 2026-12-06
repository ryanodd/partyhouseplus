if (!init)
    exit;

if ((spawnInvis % 6) > 3)
    exit;

draw_sprite(sprite_index, image_index, floor(x), floor(y));
