var i = leftString + 2;

while (i < rightString)
{
    var yss = lerp(y + 9, y + 4, (x - i) / (x - rightString));
    
    if (i < x)
        yss = lerp(y + 9, y + 4, (x - i) / (x - leftString));
    
    draw_sprite(s23_2x2, 0, round(i), round(yss));
    i += 12;
}

draw_sprite_ext(sprite_index, image_index, x, y, dir, 1, 0, c_white, 1);
