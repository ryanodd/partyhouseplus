if (!instance_exists(o09__Game))
    exit;

if (!o09__Game.survivalMode)
    exit;

if (instance_exists(o09_MapSurvival))
    exit;

var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
var _x = (_xv + 160) - 16 - 8;
scrSetFont(global.fontDigital);
draw_text(_x + 16, _yv + 64, "[[");

if (o09__Game.wave > 9)
    draw_text(_x + 16, _yv + 64, string(o09__Game.wave));
else
    draw_text(_x + 16, _yv + 64, "0" + string(o09__Game.wave));

draw_text(_x + 64 + 8, _yv + 64, "[[");

if (o09__Game.waveBest > 9)
    draw_text(_x + 64 + 8, _yv + 64, string(o09__Game.waveBest));
else
    draw_text(_x + 64 + 8, _yv + 64, "0" + string(o09__Game.waveBest));

scrSetFont(global.fontDefault);
