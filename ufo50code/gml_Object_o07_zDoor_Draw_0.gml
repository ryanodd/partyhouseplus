if (verify(o07__Game))
{
    if (o07__Game.introPlaying != 0)
        exit;
}

var doorFrame = image_index;

if (state == 0)
    doorFrame = 0;

if (state == 2)
    doorFrame = 4;

if (place_meeting(x, y, o07_eHeatRoom))
{
    draw_sprite_ext(sprite_index, doorFrame, x, y, 1, 1, 0, merge_color(c_red, c_yellow, 0.3 + (round(lengthdir_x(1, current_time / 5)) / 6)), 1);
    gpu_set_blendmode(bm_add);
}

if (state == 0)
{
    draw_sprite_ext(sprite_index, doorFrame, x, y, 1, 1, 0, image_blend, 1);
    
    if (lockLevel != 0)
    {
        if (o07__Game.clearanceLevel < lockLevel || floor(blink % 2) == 0)
            draw_sprite_ext(s07_DoorClose_Lock, lockLevel, x, y, 1, 1, 0, image_blend, 1);
        
        blink += 0.1;
    }
}
else
{
    draw_sprite_ext(sprite_index, doorFrame, x, y, 1, 1, 0, image_blend, 1);
}

if (place_meeting(x, y, o07_eHeatRoom))
    gpu_set_blendmode(bm_normal);
