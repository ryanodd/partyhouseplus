depth = 400 - y;
faceDirection = moveDirection;

if (faceDirection == DOWN || faceDirection == DOWN_RIGHT || faceDirection == DOWN_LEFT)
{
    sprite_index = s30_Pumpkin;
    image_xscale = abs(image_xscale);
}
else if (faceDirection == UP || faceDirection == UP_LEFT || faceDirection == UP_RIGHT)
{
    sprite_index = s30_PumpkinUp;
    image_xscale = abs(image_xscale);
}
else if (faceDirection == RIGHT)
{
    sprite_index = s30_PumpkinRight;
    image_xscale = abs(image_xscale);
}
else if (faceDirection == LEFT)
{
    sprite_index = s30_PumpkinRight;
    image_xscale = -1 * abs(image_xscale);
}
