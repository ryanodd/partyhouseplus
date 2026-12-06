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
var miniNearby = collision_rectangle(bbox_left - 128, bbox_top, bbox_right + 128, bbox_bottom + 96, o41_Mini, 0, 1);

if (verify(miniNearby) && !underControl)
{
    MOVE_SPEED = 1.4;
    TURN_AT_EDGE = false;
    image_speed = 0.3;
    timer++;
    
    if ((timer % 32) == 0)
    {
        if (x < miniNearby.x)
            faceDirection = RIGHT;
        else
            faceDirection = LEFT;
    }
}
else
{
    MOVE_SPEED = 0.9;
    TURN_AT_EDGE = true;
    image_speed = 0.2;
}
