if (!active)
    exit;

if (xOff > 0)
    draw_rectangle_color(xv - 8, yv - 8, xv + xOff + 8, yv + 224, c_black, c_black, c_black, c_black, 0);
else if (xOff < 0)
    draw_rectangle_color(xv + 376 + xOff, yv - 8, xv + 392, yv + 224, c_black, c_black, c_black, c_black, 0);

draw_sprite(bg38_UFO_II_veil, 0, xVeil, yVeil);
