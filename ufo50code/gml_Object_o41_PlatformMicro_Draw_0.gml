var platRight = instance_position(x + 32, y, o41_PlatformMicro);
var platLeft = instance_position(x - 8, y, o41_PlatformMicro);

if (!verify(platLeft))
    draw_sprite_part(sprite_index, image_index, 0, 0, 16, 16, x, y);
else
    draw_sprite_part(sprite_index, image_index, 16, 0, 16, 16, x, y);

if (!verify(platRight))
    draw_sprite_part(sprite_index, image_index, 32, 0, 16, 16, x + 16, y);
else
    draw_sprite_part(sprite_index, image_index, 16, 0, 16, 16, x + 16, y);

var i = y + 16;

while (i < (room_height - 96))
{
    if (!verify(platLeft))
        draw_sprite_part(sprite_index, image_index, 0, 16, 16, 16, x, i);
    else
        draw_sprite_part(sprite_index, image_index, 16, 16, 16, 16, x, i);
    
    if (!verify(platRight))
        draw_sprite_part(sprite_index, image_index, 32, 16, 16, 16, x + 16, i);
    else
        draw_sprite_part(sprite_index, image_index, 16, 16, 16, 16, x + 16, i);
    
    i += 16;
}
