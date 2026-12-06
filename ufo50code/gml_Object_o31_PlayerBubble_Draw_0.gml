if (state == 0)
{
    var _x = x;
    var _y = floor(y + yDif);
    var _yBody = floor(y + yDif + yDifBody);
    draw_sprite_ext(sBtmIdle, sDir, _x, _yBody, sFace, 1, 0, c_white, 1);
    draw_sprite_ext(sTopIdle, sDir, _x, _yBody, sFace, 1, 0, c_white, 1);
    
    if (t < 150 || (t % 6) > 2)
        draw_sprite(sBubble, image_index, _x, _y);
}
else
{
    draw_sprite_ext(sKnock, sDir, x, round(y + yDif), sFace, 1, 0, c_white, 1);
}
