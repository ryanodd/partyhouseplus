var quantizedDirection = scrQuantize(direction, 30);
draw_set_color(c_white);
draw_line(x, y, x - floor(8 * dcos(quantizedDirection)), y + floor(8 * dsin(quantizedDirection)));
