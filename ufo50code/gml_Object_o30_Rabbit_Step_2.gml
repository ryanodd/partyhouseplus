depth = 400 - y;
faceDirection = moveDirection;

if (moveDirection == STOP || state == STOPPED)
{
    image_speed = 0;
    image_index = 0;
}
else if (faceDirection == DOWN || faceDirection == DOWN_LEFT || faceDirection == DOWN_RIGHT)
{
    sprite_index = s30_Rabbit;
    image_xscale = abs(image_xscale);
    image_speed = 0.15;
}
else if (faceDirection == UP || faceDirection == UP_LEFT || faceDirection == UP_RIGHT)
{
    sprite_index = s30_RabbitUp;
    image_xscale = abs(image_xscale);
    image_speed = 0.15;
}
else if (faceDirection == RIGHT)
{
    sprite_index = s30_RabbitSide;
    image_xscale = abs(image_xscale);
    image_speed = 0.15;
}
else if (faceDirection == LEFT)
{
    sprite_index = s30_RabbitSide;
    image_xscale = -1 * abs(image_xscale);
    image_speed = 0.15;
}
