if (disableMovement)
    exit;

event_inherited();

if (dropTimer)
{
    image_speed = 0;
    image_index = 1;
}

if (deltaX != 0)
    image_speed = 0.1;
else
    image_speed = 0;
