if (state == 0 && (tflick % 3) == 0)
    exit;

draw_sprite_ext(sprite_index, image_index, round(x), round(y), face, 1, 0, c_white, 1);
