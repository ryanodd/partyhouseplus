SUB_INIT = 0;
SUB_MOVE_LEFT = 1;
SUB_SETTLE_IN_PLACE = 2;
SUB_WAIT = 3;
SUB_MOVE_RIGHT = 4;

if (substate == SUB_INIT)
{
    xVel = 0;
    xPos = 384;
    xFinal = 384 - NOTIF_WIDTH;
    scrSwitchSub(SUB_MOVE_LEFT);
}
else if (substate == SUB_MOVE_LEFT)
{
    xPos += xVel;
    
    if (xVel > -8)
        xVel--;
    
    if (xPos <= xFinal)
        scrSwitchSub(SUB_SETTLE_IN_PLACE);
}
else if (substate == SUB_SETTLE_IN_PLACE)
{
    xPos += xVel;
    
    if (xVel < 1)
        xVel += 4;
    
    if (xPos >= xFinal)
    {
        xVel = 0;
        xPos = xFinal;
        scrSwitchSub(SUB_WAIT);
    }
}
else if (substate == SUB_WAIT)
{
    if (stateCounter++ >= 300)
        scrSwitchSub(SUB_MOVE_RIGHT);
}
else if (substate == SUB_MOVE_RIGHT)
{
    xPos += xVel;
    
    if (xVel < 8)
        xVel += 4;
    
    if (xPos >= 384)
        scrSwitchState(STATE_INACTIVE);
}
