if (o22_Game.state == o22_Game.STATE_VICTORY || o22_Game.state == o22_Game.STATE_MATCH_OVER)
    exit;

if (other.state != other.STATE_RESET && other.state != other.STATE_STUNNED && faceDir != other.faceDir && active)
{
    with (other)
    {
        state = STATE_STUNNED;
        stunCount = 12;
        z = 1;
        zVel = 3;
        chargeCount = 0;
        scr22_AmmoChange(-1);
    }
    
    if (x < other.x)
        other.xVel = 1;
    else
        other.xVel = -1;
    
    active = false;
}
