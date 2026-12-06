if (speedRating > 2)
    speedRating = 2;

if (speedRating < -2)
    speedRating = -2;

if (speedRating == -2)
    moveSpeed = SPEED_SLOWER;

if (speedRating == -1)
    moveSpeed = SPEED_SLOW;

if (speedRating == 0)
    moveSpeed = SPEED_DEFAULT;

if (speedRating == 1)
    moveSpeed = SPEED_FAST;

if (speedRating == 2)
    moveSpeed = SPEED_FASTER;

image_angle = (faceDirection - 1) * 90;

if (stopMovement)
    image_speed = 0;

if (moveTimer && (deltaX != 0 || deltaY != 0))
{
    image_speed = moveSpeed / 10;
}
else
{
    image_speed = 0;
    image_index = 0;
}
