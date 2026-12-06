if (disableMovement)
    exit;

event_inherited();
image_speed = 0;

if (onGround)
    image_index = 0;
else
    image_index = 1;
