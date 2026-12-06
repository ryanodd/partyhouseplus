if (isHacking == -4 && hackingLerp == 0 && hackingProg == 0 && !other.noLeech && other.visible)
{
    if (other.type == 1 || other.weakSpot == 4)
    {
        angleSpeed = 0;
        exit;
    }
    
    isHacking = other.id;
    other.invincibility = 20;
}

if (!verify(isHacking))
    exit;

if (hackingLerp == 1 && other.hp > 0 && isHacking == other.id)
{
    if (o07_Player.leechFrom == other.id && o07_Player.leechNum == -1)
    {
        other.hp = max(other.hp - damage, 1);
        o07_Player.leechNum = ceil(point_distance(o07_Player.x, o07_Player.y, x, y) / 8);
    }
    
    if ((hackingProg % 15) == 0 && other.weakSpot == 0)
    {
        other.hp = max(other.hp - damage, 1);
        other.blink = 5;
    }
    
    if ((hackingProg % 3) < 2)
    {
        with (other.id)
        {
            x = xprevious;
            y = yprevious;
            alarm[11] = 1;
        }
    }
}
