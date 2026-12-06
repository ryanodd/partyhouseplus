if (o22_Game.state == o22_Game.STATE_VICTORY || o22_Game.state == o22_Game.STATE_MATCH_OVER)
    exit;

if (other.state != other.STATE_RESET)
{
    with (other)
    {
        scrSfx(sfx_damage01, 70);
        state = STATE_STUNNED;
        stunCount = 12;
        z = 1;
        zVel = 3;
        chargeCount = 0;
        scr22_AmmoChange(-1);
    }
    
    if (direction == 0)
        other.xVel = 1;
    else
        other.xVel = -1;
    
    instance_destroy();
}
