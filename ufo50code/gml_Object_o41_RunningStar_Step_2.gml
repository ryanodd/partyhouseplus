if (disableMovement)
    exit;

event_inherited();

if (mode == PATROL || climbing)
{
    image_speed = 0.3;
}
else
{
    image_speed = 0;
    image_index = 0;
}
