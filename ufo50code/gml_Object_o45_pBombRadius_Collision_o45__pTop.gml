if (other.invincibility == 0 && other.hp > 0)
{
    if (stun)
    {
    }
    else
    {
        o45__Game.hp = 0;
        
        with (other.id)
        {
            direction = point_direction(other.x, other.y, x, y);
            xVel = 0;
            yVel = 0;
            speed = 4;
            invincibility = 24;
            blink = 12;
            alarm[11] = 1;
            alarm[10] = 1;
            moveCount = 120;
            stunCount = 12;
        }
    }
    
    with (other.id)
    {
        invincibility = 10;
        blink = 10;
        alarm[11] = 1;
        alarm[1] = -1;
    }
}
