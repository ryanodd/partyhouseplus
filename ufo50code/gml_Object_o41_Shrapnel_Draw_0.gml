var xDraw = x;
var yDraw = y;

if (imageAngle == 90 || imageAngle == 180)
    yDraw += 8;

if (imageAngle == 180 || imageAngle == 270)
    xDraw += 8;

var flickerOn = false;

if (poisoned && (floor(flickerTimer / 8) % 2) == 0)
    flickerOn = true;

if (flickerOn)
    gpu_set_fog(true, global.palette[12], 0, 0);

draw_sprite_general(sprite_index, image_index, sprite_xoffset, sprite_yoffset, 8, 8, xDraw, yDraw, 1, 1, imageAngle, c_white, c_white, c_white, c_white, 1);

if (flickerOn)
    gpu_set_fog(false, global.palette[12], 0, 0);
