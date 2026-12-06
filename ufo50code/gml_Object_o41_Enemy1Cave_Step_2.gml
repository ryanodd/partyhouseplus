if (disableMovement)
    exit;

event_inherited();
image_speed = 0;

if (onGround)
{
    image_index = 0;
    
    if (hopTimer >= 80 && hopTimer <= 120)
        image_index = 1;
}
else
{
    image_index = 1;
}
