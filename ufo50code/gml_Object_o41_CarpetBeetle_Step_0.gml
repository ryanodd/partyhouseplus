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
{
    TURN_AT_EDGE = false;
    harmful = false;
}

event_inherited();
