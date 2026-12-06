if (!verify(o41_Game))
    exit;

image_speed = 0;
image_index = 0;
depth = 100;
x = 80;
y = 8;
draw_self();
scrSetFont(global.fontDefault);
draw_set_color(global.palette[14]);
var msg;

if (room == rm41_Regular)
    msg = scrStringExt("cut_intro_1", "*", o41_Game.DIALOGUE_LENGTH, 0);
else
    msg = scrStringExt("cut_intro_alt", "8", o41_Game.DIALOGUE_LENGTH, 0);

draw_text_ext(96, 24, msg, 16, 192);

if (camera_get_view_x(view_get_camera(0)) >= 384)
    instance_destroy();
