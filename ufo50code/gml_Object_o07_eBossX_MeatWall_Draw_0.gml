var _offsetX = 0;

if (leftWall)
{
    draw_rectangle_color(o07__Game.areaX - 32, o07__Game.areaY, x + 20, o07__Game.areaY + o07__Game.areaHeight, c_black, c_black, c_black, c_black, 0);
    var i;
    
    for (i = 0; i < image_yscale; i++)
    {
        if (wriggleAmt > 0)
            _offsetX = round(lengthdir_x(4 * wriggleAmt, (wriggleTime / 5) + (i * (30 + lengthdir_x(15, wriggleTime / 13)))) / 4) * 8;
        
        draw_sprite_ext(s07_eSpikesRed, 0, x + 8 + _offsetX + 16 + (4 * ((current_second + i) % 2)), y + (16 * i), 1, 1, 0, c_white, 1);
        draw_sprite_part(bg07_GravGuns, 0, 96, 304, 64, 16, (x - 32) + _offsetX, y + (16 * i));
    }
    
    draw_sprite_part(bg07_GravGuns, 0, 128, 320, 16, 16, x + 17, y - 16);
    draw_sprite_part(bg07_GravGuns, 0, 128, 288, 16, 16, x + 17, y + (16 * i));
}
else
{
    draw_rectangle_color(o07__Game.areaX + o07__Game.areaWidth + 32, o07__Game.areaY, x + 12, o07__Game.areaY + o07__Game.areaHeight, c_black, c_black, c_black, c_black, 0);
    var i;
    
    for (i = 0; i < image_yscale; i++)
    {
        if (wriggleAmt > 0)
            _offsetX = round(lengthdir_x(4 * wriggleAmt, (wriggleTime / 5) + (i * (30 + lengthdir_x(15, wriggleTime / 11))) + 90) / 4) * 4;
        
        draw_sprite_ext(s07_eSpikesRed, 0, (x + _offsetX) - 8 - (4 * ((current_second + i) % 2)), y + (16 * i), 1, 1, 0, c_white, 1);
        draw_sprite_part(bg07_GravGuns, 0, 80, 304, 64, 16, x + _offsetX, y + (16 * i));
    }
    
    draw_sprite_part(bg07_GravGuns, 0, 96, 320, 16, 16, x, y - 16);
    draw_sprite_part(bg07_GravGuns, 0, 96, 288, 16, 16, x + 1, y + (16 * i));
}
