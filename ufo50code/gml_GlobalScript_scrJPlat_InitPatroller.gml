function scrJPlat_InitPatroller()
{
    MOVE_SPEED = 0.9;
    MOVE_ACCELERATION = 0.3;
    TURN_AT_EDGE = true;
    TURN_AT_WALL = true;
    TURN_AT_ROOM_EDGE = false;
    TURN_AT_OBJECT_JT = false;
    TURN_AT_OBJECT_NS = false;
    TURN_AT_PATROLLER = false;
    EDGE_PIXEL_TOLERANCE = 3;
    DROP_PIXEL_TOLERANCE = 4;
    AIR_PATROL = false;
    STOP = 0;
    PATROL = 1;
    CHASE = 2;
    faceDirection = RIGHT;
    mode = PATROL;
    directionChanged = 0;
    disableMovement = false;
    return true;
}
