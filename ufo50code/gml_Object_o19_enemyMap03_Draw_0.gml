var img = 0;

if (t < 2)
    img = 1;

for (i = 0; i < 6; i++)
{
    var xb = lerp(xBase, x, 0.16666666666666666 * i);
    var yb = lerp(yBase, y, 0.16666666666666666 * i);
    
    if (i == 2 || i == 3)
        yb += max(0, (48 - dist) * 0.2);
    else if (i == 1 || i == 4)
        yb += max(0, (48 - dist) * 0.1);
    
    draw_sprite(sprite_index, img, round(xb), round(yb));
}

draw_sprite(sprite_index, img, round(x), round(y));
