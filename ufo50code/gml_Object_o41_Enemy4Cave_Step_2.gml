if (disableMovement)
    exit;

event_inherited();
image_speed = 0.2;
timeAlive++;

if (timeAlive >= 4)
{
    with (point)
    {
        x = other.x;
        y = other.y;
        image_angle = 0;
        
        if (other.climbing && other.faceDirection == 1)
            image_angle = 90;
        else if (other.climbing && other.faceDirection == -1)
            image_angle = -90;
    }
}
