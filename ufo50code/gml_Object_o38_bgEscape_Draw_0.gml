for (var i = 0; i < 6; i++)
{
    var xx = i * 256;
    
    for (var j = 0; j < 5; j++)
    {
        var yy = 400 + (j * 256);
        draw_sprite_part(bg38_UFO_II_bg, 0, 512, 256, 256, 256, xx, yy);
    }
}

draw_sprite(bg38_UFO_II_void, 0, 0, 1072);
draw_sprite(bg38_UFO_II_void, 0, 464, 816);
draw_sprite(bg38_UFO_II_void, 0, 928, 1200);
draw_sprite(bg38_UFO_II_void, 0, 448, 352);
