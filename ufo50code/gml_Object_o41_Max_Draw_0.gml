event_inherited();
scr41_DrawMaxWings(x, y);
talkTimer++;

if (talkActive && verify(o41_Game) && o41_Game.state != o41_Game.STATE_CUTSCENE)
    draw_sprite_ext(s41_UpArrow, floor(talkTimer / 16) % 2, x, y - sprite_yoffset, 1, 1, 0, c_white, 1);
