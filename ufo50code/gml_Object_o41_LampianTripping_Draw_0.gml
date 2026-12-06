var showArrow = false;

with (o41_Mini)
{
    if (collision_rectangle(bbox_left - 16, bbox_top - 16, bbox_right + 16, bbox_bottom, other.id, false, true))
        showArrow = true;
}

scrFlicker(id, global.palette[12], 18, 6, x, y, faceDirection, 1, 0);
activeTimer++;

if (showArrow && verify(o41_Game) && o41_Game.state != o41_Game.STATE_CUTSCENE)
    draw_sprite_ext(s41_UpArrow, floor(activeTimer / 16) % 2, x, y - sprite_yoffset - 8, 1, 1, 0, c_white, 1);
