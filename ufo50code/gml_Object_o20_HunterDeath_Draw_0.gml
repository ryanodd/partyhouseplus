var onWall;

if (instance_position(x + 16, y + 16, o20_Wall))
    onWall = true;
else
    onWall = false;

if (onWall)
    yShift = -12;
else
    yShift = -4;

scrSpriteColored(sprite_index, image_index, x, y + yShift, image_xscale, image_yscale, spriteColor);
