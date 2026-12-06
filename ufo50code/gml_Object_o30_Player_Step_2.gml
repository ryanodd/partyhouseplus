depth = 400 - (y + 16);

if (faceDirection == UP)
    sprite_index = s30_PlayerUp;
else if (faceDirection == DOWN)
    sprite_index = s30_PlayerDown;
else if (faceDirection == RIGHT)
    sprite_index = s30_PlayerRight;
else if (faceDirection == LEFT)
    sprite_index = s30_PlayerLeft;
else if (faceDirection == DOWN_LEFT)
    sprite_index = s30_PlayerDownLeft;
else if (faceDirection == DOWN_RIGHT)
    sprite_index = s30_PlayerDownRight;
else if (faceDirection == UP_LEFT)
    sprite_index = s30_PlayerUpLeft;
else if (faceDirection == UP_RIGHT)
    sprite_index = s30_PlayerUpRight;

if (dashTimer)
{
    image_speed = 0.6;
}
else if (deltaX != 0 || deltaY != 0)
{
    image_speed = 0.2;
}
else
{
    image_speed = 0;
    image_index = 0;
}
