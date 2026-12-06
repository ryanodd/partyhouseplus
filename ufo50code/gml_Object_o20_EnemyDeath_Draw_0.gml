var onWall;

if (instance_position(x + 16, y + 16, o20_Wall))
    onWall = true;
else
    onWall = false;

if (onWall)
    yShift = -12;
else
    yShift = -4;

gpu_set_fog(true, spriteColor, 0, 0);
draw_sprite_ext(sprite_index, image_index, x + holeShiftX, y + yShift + squishShift + holeShiftY, image_xscale, image_yscale, image_angle, c_white, 1);
gpu_set_fog(false, spriteColor, 0, 0);
