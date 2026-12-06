var eyeImg = 1;

if (spd == 2)
    eyeImg = 0;

draw_sprite(s16_eChopperEye, eyeImg, x + 8 + lengthdir_x(14, dir), y + 8 + lengthdir_y(14, dir));
draw_sprite(s16_eChopperEye, eyeImg, x + 8 + lengthdir_x(14, dir + 180), y + 8 + lengthdir_y(14, dir + 180));
event_inherited();
