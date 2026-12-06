if (!disableMovement)
    event_inherited();

if (instance_place(x, y, o41_LeftArrow))
    faceDirection = LEFT;

if (instance_place(x, y, o41_RightArrow))
    faceDirection = RIGHT;
