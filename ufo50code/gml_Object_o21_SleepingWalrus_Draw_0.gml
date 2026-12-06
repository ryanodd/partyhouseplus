if (state != STATE_SWIMMING)
    draw_sprite_ext(sprite_index, image_index, x, y, faceDirection, 1, 0, c_white, 1);
else
    draw_sprite_ext(sprite_index, image_index, x, round(startY + (5 * dsin(degreePos))), faceDirection, 1, 0, c_white, 1);

if (state == STATE_AWAKENED)
{
    if (image_index == FRAME_SIT || image_index == FRAME_TURN2)
        draw_sprite_ext(s21_Curious, 0, x + (8 * faceDirection), y - 8, faceDirection, 1, 0, c_white, 1);
    else if (image_index == FRAME_TURN1)
        draw_sprite_ext(s21_Curious, 1, x + (8 * faceDirection), y - 8, faceDirection, 1, 0, c_white, 1);
}

if (state == STATE_SHOUT)
{
    draw_sprite_ext(sprite_index, FRAME_EAT, x, y, faceDirection, 1, 0, c_white, 1);
    draw_sprite_ext(s21_Curious, 2, x + (16 * faceDirection), y - 8, faceDirection, 1, 0, c_white, 1);
}
