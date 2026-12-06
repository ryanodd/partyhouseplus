if (disableMovement)
    exit;

var target = instance_nearest(x, y, o41_ArmyAnt);

if (!verify(target))
    target = o41_Mini;

event_inherited();

if (scr41_OnScreen(id))
    moveTimer++;

if (moveTimer >= 80 && verify(target))
{
    moveTimer = 0;
    
    if (abs(target.y - y) <= 64)
    {
        TURN_AT_EDGE = false;
        
        if (target.x <= x)
            faceDirection = LEFT;
        else
            faceDirection = RIGHT;
    }
    else
    {
        TURN_AT_EDGE = true;
    }
}
