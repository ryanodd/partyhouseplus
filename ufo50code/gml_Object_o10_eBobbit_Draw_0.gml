if (drawMe)
{
    var _d = max(point_distance(xstart, ystart, x, y), 1);
    var _dir = point_direction(xstart, ystart, x, y);
    
    for (var i = 0; i < _d; i += 8)
        draw_sprite(s10_BobbitBody, 0, round(lerp(x, xstart, i / _d)), round(lerp(y, ystart, i / _d)));
    
    draw_self();
}
