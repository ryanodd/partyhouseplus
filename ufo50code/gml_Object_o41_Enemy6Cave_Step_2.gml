if (disableMovement)
    exit;

event_inherited();

if (onGround)
{
    sprite_index = s41_Enemy6Cave;
    image_speed = 0.2;
    
    with (point)
    {
        x = -32;
        y = -32;
    }
    
    ignoreThrown = false;
}
else if ((gravDir * deltaY) > 0)
{
    sprite_index = s41_Enemy6Cave;
    image_speed = 0.3;
    
    with (point)
    {
        x = -32;
        y = -32;
    }
    
    ignoreThrown = false;
}
else if (!underControl)
{
    sprite_index = s41_Enemy6LeapCave;
    
    with (point)
    {
        x = other.x;
        y = other.y;
    }
    
    if (GRAVITY > 0)
        ignoreThrown = true;
    else
        ignoreThrown = false;
}
else
{
    sprite_index = s41_Enemy6Cave;
    image_speed = 0.3;
    
    with (point)
    {
        x = -32;
        y = -32;
    }
    
    ignoreThrown = false;
}
