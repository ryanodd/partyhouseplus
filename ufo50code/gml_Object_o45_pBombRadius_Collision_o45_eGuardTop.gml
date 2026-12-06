if (other.invincibility == 0 && other.hp > 0)
{
    if (!(stun && other.sleepCount > 0) || !stun)
    {
        other.direction = point_direction(x, y, other.x, other.y);
        other.speed = 4;
    }
    
    other.invincibility = 10;
    other.blink = 10;
    other.alarm[11] = 1;
    other.alarm[1] = -1;
    
    if (stun)
        other.sleepCount = other.sleepCountMax;
    else
        other.hp -= 4;
}
