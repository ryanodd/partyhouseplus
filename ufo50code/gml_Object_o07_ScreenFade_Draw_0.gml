draw_set_color(fadeColor);
var a = round((time / timeMax) * alphaSteps) / alphaSteps;
draw_set_alpha(a);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1);
draw_set_alpha(16777215);
