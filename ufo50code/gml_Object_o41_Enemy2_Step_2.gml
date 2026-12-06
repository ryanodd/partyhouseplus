if (disableMovement)
    exit;

event_inherited();

if (MOVE_SPEED > 0.9)
    image_speed = 0.3;
else
    image_speed = 0.2;
