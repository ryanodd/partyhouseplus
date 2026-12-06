var yj = floor((camera_get_view_y(view_get_camera(0)) - y) / 16);

for (var i = 0; i < image_xscale; i++)
{
    for (var j = yj; j < image_yscale; j++)
    {
        var img = 1;
        
        if (abs(j % 2) == yimg)
            img = 0;
        
        draw_sprite(sprite_index, img, x + (i * 16), y + (j * 16));
    }
}
