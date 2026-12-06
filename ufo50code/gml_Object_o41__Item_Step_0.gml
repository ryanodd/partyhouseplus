if (disableMovement)
    exit;

event_inherited();

if (destroy)
{
    destroy++;
    
    if (destroy > 2)
        instance_destroy();
}

if (aX >= (room_width - 16))
{
    aX = room_width - 16;
    x = aX;
}

if (aX <= 0)
{
    aX = 0;
    x = aX;
}

if (jumpDownTimer)
{
    ignoreFloor = true;
    jumpDownTimer -= 1;
    
    if (jumpDownTimer == 0)
        ignoreFloor = false;
}
