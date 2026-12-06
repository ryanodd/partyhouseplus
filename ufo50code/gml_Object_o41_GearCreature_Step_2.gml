if (disableMovement)
    exit;

event_inherited();

if (deltaX != 0 || deltaY != 0)
    image_speed = 0.35;
else
    image_speed = 0.05;
