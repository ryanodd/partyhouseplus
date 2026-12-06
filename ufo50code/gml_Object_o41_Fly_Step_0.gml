if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    
    with (o41_Mini)
        other.faceDirection = faceDirection;
    
    command = false;
    
    if (MOVE_SPEED == 0.9)
    {
        MOVE_SPEED = 1.7;
        scrFX(s41_FlySweat, 0.2, x, y);
    }
    else
    {
        MOVE_SPEED = 0.9;
    }
}

if (underControl)
    harmful = false;

event_inherited();
deltaY = 0;

if (scrJPlat_CollisionJT(o41_LeftArrow))
    faceDirection = LEFT;

if (scrJPlat_CollisionJT(o41_RightArrow))
    faceDirection = RIGHT;
