if (state == 2 && moveCount < 100)
    image_angle = (moveCount div 2) * 90;
else
    image_angle = 0;

if (faceLeft)
    image_xscale = -1;
else
    image_xscale = 1;

if (blink > 0)
{
    if (!blinkToggle)
        draw_self();
}
else if (state == 3 || state == 0)
{
    var _x_offset = sprite_get_xoffset(sprite_index);
    var _y_offset = sprite_get_yoffset(sprite_index);
    
    for (var xx = 0; xx < 64; xx += 16)
    {
        for (var yy = 0; yy < 64; yy += 16)
        {
            var xcheck = (x + (xx * image_xscale)) - (_x_offset * image_xscale);
            var ycheck = (y + yy) - _y_offset;
            
            if (!position_meeting(xcheck + (8 * image_xscale), ycheck + 8, obj_floor))
            {
                draw_sprite_part_ext(sprite_index, image_index, xx, yy, 16, 16, xcheck, ycheck, image_xscale, image_yscale, c_white, 1);
            }
            else
            {
                if ((moveCount % 2) == 0 && (!position_meeting(xcheck + (8 * image_xscale), ycheck + 24, obj_floor) || !position_meeting(xcheck + (8 * image_xscale), ycheck - 8, obj_floor) || !position_meeting((xcheck + (8 * image_xscale)) - 16, ycheck, obj_floor) || !position_meeting(xcheck + (8 * image_xscale) + 16, ycheck, obj_floor)))
                    draw_sprite_part_ext(sprite_index, image_index, xx, yy, 16, 16, xcheck, ycheck, image_xscale, image_yscale, c_white, 1);
                
                if (yy > 0 && yy < 48 && xx > 0 && xx < 48 && (x != xprevious || y != yprevious) && scrIRandom(10) <= 1)
                    instance_create(xcheck + (8 * image_xscale) + scrIRandomRange(-8, 8), ycheck + 8 + scrIRandomRange(-8, 8), oFX_CloudPuff);
            }
        }
    }
}
else
{
    draw_self();
}
