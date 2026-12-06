var xb = camera_get_view_x(view_get_camera(0)) + 128;
var yb = camera_get_view_y(view_get_camera(0)) + 32;
draw_sprite(s46_Results, 0, xb, yb);
scrSetFont(global.fontTall);
scrStringDraw(xb + 8, yb + 8, "results_planet_clear");
scrSetFont(global.fontDefault);
var scoreCol = 16777215;

if (state == 3)
    scoreCol = global.palette[16];

if (step > 0)
{
    scrStringDraw(xb + 8, yb + 40, "results_clear_bonus");
    draw_set_color(scoreCol);
    draw_text(xb + 88, yb + 48, strClear);
    draw_set_color(c_white);
}

if (step > 1)
{
    scrStringDraw(xb + 8, yb + 64, "results_speed_bonus");
    draw_set_color(scoreCol);
    draw_text(xb + 88, yb + 72, strSpeed);
    draw_set_color(c_white);
}

if (step > 2)
{
    scrStringDraw(xb + 8, yb + 88, "results_nohit_bonus");
    draw_set_color(scoreCol);
    draw_text(xb + 88, yb + 96, strNohit);
    draw_set_color(c_white);
}

draw_set_color(global.palette[7]);
draw_text(xb + 8, yb + 120, "-P1-");
draw_set_color(c_white);
draw_text(xb + 8, yb + 128, strScore1);
draw_set_color(global.palette[3]);
draw_text(xb + 72, yb + 120, "-P2-");
draw_set_color(c_white);
draw_text(xb + 72, yb + 128, strScore2);

if (global.numPlayers == 1)
{
    draw_rectangle_color(xb + 88, yb + 144, xb + 88 + 15, yb + 144 + 7, c_black, c_black, c_black, c_black, 0);
    draw_sprite(s46_Player1, 2, xb + 96, yb + 144);
}
else
{
    draw_rectangle_color(xb + 72, yb + 144, xb + 72 + 31, yb + 144 + 7, c_black, c_black, c_black, c_black, 0);
    draw_sprite(s46_Player1, 2, (xb + 96) - 16, yb + 144);
    draw_sprite(s46_Player2, 2, xb + 96, yb + 144);
}

draw_text(xb + 104, yb + 144, "X" + string(clamp(global.g46_continues, 0, 9)));
