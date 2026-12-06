if (disableMovement)
    exit;

event_inherited();

if (deltaX != 0)
    image_speed = 0.2;
else
    image_speed = 0;
