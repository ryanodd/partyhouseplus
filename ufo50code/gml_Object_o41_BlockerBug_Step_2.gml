if (disableMovement)
    exit;

event_inherited();

if (deltaX != 0)
    image_speed = 0.12;
else
    image_speed = 0.05;

with (jaws)
{
    x = other.x;
    y = other.y;
    image_xscale = other.faceDirection;
}
