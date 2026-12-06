if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    
    with (o41_Mini)
        other.faceDirection = faceDirection;
    
    if (mode == PATROL)
        mode = STOP;
    else
        mode = PATROL;
    
    command = false;
}

if (underControl)
    harmful = false;

event_inherited();
rider = scr41_ObjectGetRider(id);

if (verify(rider) && !underControl)
{
    MOVE_SPEED = 1.4;
    TURN_AT_EDGE = false;
    image_speed = 0.3;
}
else
{
    MOVE_SPEED = 0.9;
    TURN_AT_EDGE = true;
    image_speed = 0.2;
}
