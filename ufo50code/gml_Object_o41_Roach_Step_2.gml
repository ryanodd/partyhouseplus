if (disableMovement)
    exit;

event_inherited();

if (MOVE_SPEED >= 10 && mode != STOP)
{
    image_speed = 0.4;
}
else if (MOVE_SPEED > 0 && mode != STOP)
{
    image_speed = 0.2;
}
else
{
    image_speed = 0;
    image_index = 1;
}
