if (!drawUnderPlayer)
    event_inherited();
else if (verify(o41_Mini))
    draw_sprite_ext(sprite_index, image_index, x, bboxBottom(o41_Mini) + 8, faceDirection, yFlip, 0, c_white, 1);
