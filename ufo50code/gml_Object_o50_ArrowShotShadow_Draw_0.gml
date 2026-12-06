draw_set_color(c_black);
var quantizedDirection = scrQuantize(parent.direction, 30);
draw_line(parent.x, parent.y + 8, parent.x + floor(6 * dcos(quantizedDirection)), (parent.y - floor(6 * dsin(quantizedDirection))) + 8);
