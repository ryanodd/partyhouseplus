if (disableMovement)
    exit;

event_inherited();

if (onGround)
{
    sprite_index = s41_Enemy6;
    image_speed = 0.2;
    
    with (point)
    {
        x = -32;
        y = -32;
    }
}
else if (deltaY > 0)
{
    sprite_index = s41_Enemy6;
    image_speed = 0.3;
    
    with (point)
    {
        x = -32;
        y = -32;
    }
}
else if (!underControl)
{
    sprite_index = s41_Enemy6Leap;
    
    with (point)
    {
        x = other.x;
        y = other.y;
    }
}
else
{
    sprite_index = s41_Enemy6;
    image_speed = 0.3;
    
    with (point)
    {
        x = -32;
        y = -32;
    }
}
