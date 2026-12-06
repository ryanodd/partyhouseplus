if (global.g10_playerIsDead)
    exit;

if (dashing && o10_Game.drillSys && !blink)
{
    if (other.hp > 8)
        event_user(4);
    
    with (other.id)
    {
        hp -= 8;
        
        if (doesBump)
        {
            bump = 30;
            var _dir = point_direction(other.x, other.y, x, y);
            direction = _dir;
            speed = 3;
        }
    }
}
else
{
    event_user(0);
    
    with (other.id)
    {
        if (doesBump)
        {
            bump = 30;
            var _dir = point_direction(other.x, other.y, x, y);
            direction = _dir;
            speed = 3;
        }
        
        if (object_index == o10_eVampire)
            hp = min(hp + 10, o10_Game.vampireHP_max);
    }
}
