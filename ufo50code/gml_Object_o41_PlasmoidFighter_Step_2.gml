if (disableMovement)
    exit;

event_inherited();
image_speed = 0.1;

with (spear)
{
    x = other.x;
    y = other.y;
    image_xscale = other.faceDirection;
}
