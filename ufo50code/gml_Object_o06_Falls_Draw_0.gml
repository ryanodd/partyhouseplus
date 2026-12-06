for (var i = 0; i < image_xscale; i++)
{
    var _x = x + (i * 16);
    
    for (var j = 0; j < (image_yscale - 1); j++)
    {
        var _y = y + (j * 16);
        draw_sprite(s06_Falls, img1, _x, _y);
    }
    
    draw_sprite(s06_FallsBase, img2, _x, y + (16 * (image_yscale - 1)));
}
