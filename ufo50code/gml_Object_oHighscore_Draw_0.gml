if (state < 10)
    exit;

draw_clear_alpha(cb, 1);
var xv = camera_get_view_x(view_get_camera(0)) + 128;
var yv = camera_get_view_y(view_get_camera(0)) + 48;
scrDrawMenuBorder(xv - 32, yv - 40, 184, 200);
draw_rectangle_color(xv + 8, yv - 40, xv + 111, yv - 32, cb, cb, cb, cb, 0);
draw_text_ce(camera_get_view_x(view_get_camera(0)) + 192, yv - 40, scrStringManual("hi_title", 0), 0);
draw_text(xv - 16, yv - 16, scrStringManual("hi_rank", 0));
draw_text(xv + 32, yv - 16, scrStringManual("hi_name", 0));
draw_text(xv + 80, yv - 16, scrStringManual("hi_score", 0));

for (var i = 0; i < 10; i++)
{
    var flick = false;
    draw_set_color(global.palette[0]);
    
    if (i == newPos[0])
    {
        if (done[0] == 0)
            draw_set_color(pcol[0]);
        else if (done[0] == 1 && t == 0)
            flick = true;
    }
    
    if (i == newPos[1])
    {
        if (done[1] == 0)
            draw_set_color(pcol[1]);
        else if (done[1] == 1 && t == 0)
            flick = true;
    }
    
    if (!flick)
    {
        var xpos;
        
        if (i != 9)
            xpos = xv;
        else
            xpos = xv - 8;
        
        draw_text(xpos, yv + (16 * i), string(i + 1) + ".");
        draw_text(xv + 32, yv + (16 * i), hstable[i][0]);
        
        for (var j = 0; j < 2; j++)
        {
            if (i == newPos[j] && done[j] == 0 && tt[j] == 0)
            {
                var _xx = xv + 32 + (8 * sel2[j]);
                var _yy = yv + (16 * i);
                draw_rectangle_color(_xx, _yy, _xx + 8, _yy + 8, cb, cb, cb, cb, 0);
            }
        }
        
        var strScore = string(hstable[i][1]);
        draw_text((xv + 136) - (string_length(strScore) * 8), yv + (16 * i), strScore);
    }
}

draw_set_color(global.palette[0]);
