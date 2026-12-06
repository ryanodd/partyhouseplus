depth = 400 - y;
faceDirection = moveDirection;
var moveAngle = point_direction(0, 0, deltaX, deltaY);

if (moveAngle < 0)
    moveAngle += 360;

if (moveDirection == STOP || state == STOPPED)
{
    image_speed = 0;
    image_index = 0;
}
else if (moveAngle >= 225 && moveAngle < 315)
{
    sprite_index = s30_RunnerDown;
    image_xscale = abs(image_xscale);
    image_speed = 0.3;
}
else if (moveAngle >= 45 && moveAngle < 135)
{
    sprite_index = s30_RunnerUp;
    image_xscale = abs(image_xscale);
    image_speed = 0.3;
}
else if (moveAngle < 45 || moveAngle >= 315)
{
    sprite_index = s30_RunnerRight;
    image_xscale = abs(image_xscale);
    image_speed = 0.3;
}
else if (moveAngle >= 135 && moveAngle < 225)
{
    sprite_index = s30_RunnerRight;
    image_xscale = -1 * abs(image_xscale);
    image_speed = 0.3;
}
