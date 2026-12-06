if (other.invincibility == 0 && other.hp > 0)
{
    if (stun)
    {
        exit;
    }
    else
    {
        other.hp -= 10;
        other.direction = point_direction(x, y, other.x, other.y);
        other.speed = 4;
    }
    
    with (other.id)
    {
        invincibility = 10;
        blink = 10;
        alarm[11] = 1;
        alarm[1] = -1;
    }
}
