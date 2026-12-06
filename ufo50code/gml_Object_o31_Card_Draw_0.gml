if (state == 1)
{
    draw_sprite(sprite_index, image_index, x, y - tDrop);
}
else if (state == 2)
{
    if (t < 210 || (t % 6) > 2)
    {
        var _img = image_index;
        
        if (tBlink > 0)
            _img += 5;
        
        draw_sprite(sprite_index, _img, x, y);
    }
}
