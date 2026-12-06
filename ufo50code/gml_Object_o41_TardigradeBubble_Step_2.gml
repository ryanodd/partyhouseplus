if (disableMovement)
    exit;

event_inherited();

if (image_index >= 3)
{
    image_index = 3;
    image_speed = 0;
}
