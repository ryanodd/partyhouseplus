if (global.cheatID == 1)
    exit;

if (invisCount < 15 && (invisCount % 2) == 0)
{
    draw_sprite_ext(s22_Ball, round(image_index), x, y, 1, 1, 0, c_black, 1);
    
    if (abs(spin) > 0)
        draw_sprite_ext(sprite_index, round(image_index), x + lengthdir_x(4, current_time * 0.5), y - z, 1, 1, 0, c_white, 1);
    else
        draw_sprite_ext(sprite_index, round(image_index), x, y - z, 1, 1, 0, c_white, 1);
}
