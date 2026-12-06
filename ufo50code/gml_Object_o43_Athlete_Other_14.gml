if (SPECIAL_ACTION == SA_VORTEX || SPECIAL_ACTION == SA_VORTEX_PLUS)
{
    var longestDistance = 0;
    var farthestBag = -4;
    
    with (o43_BeanbagSliding)
    {
        var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
        var bbSpeed = point_distance(0, 0, deltaX, deltaY);
        
        if (dist > longestDistance && (team != other.team || bbSpeed < 1))
        {
            longestDistance = dist;
            farthestBag = id;
        }
    }
    
    with (o43_Beanbag)
    {
        if (other.team == 1 && x >= other.RIGHT_BOUNDARY)
        {
            var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
            
            if (dist > longestDistance)
            {
                longestDistance = dist;
                farthestBag = id;
            }
        }
        
        if (other.team == 2 && x <= other.LEFT_BOUNDARY)
        {
            var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
            
            if (dist > longestDistance)
            {
                longestDistance = dist;
                farthestBag = id;
            }
        }
    }
    
    with (o43_BeanbagPassed)
    {
        var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
        
        if (dist > longestDistance)
        {
            longestDistance = dist;
            farthestBag = id;
        }
    }
    
    with (o43_SpecialFlaming)
    {
        var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
        
        if (dist > longestDistance && team != other.team)
        {
            longestDistance = dist;
            farthestBag = id;
        }
    }
    
    with (o43_SpecialBoomerang)
    {
        var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
        
        if (dist > longestDistance && team != other.team)
        {
            longestDistance = dist;
            farthestBag = id;
        }
    }
    
    with (o43_SpecialBomb)
    {
        var dist = point_distance(other.x, other.y - other.jumpDelta, x, y);
        
        if (dist > longestDistance && team != other.team)
        {
            longestDistance = dist;
            farthestBag = id;
        }
    }
    
    if (verify(farthestBag))
    {
        if (is_array(opponents))
        {
            for (var i = 0; i < numOpponents; i++)
            {
                if (collision_line(x, y + 8, farthestBag.x, farthestBag.y, opponents[i], 0, 1))
                    fire2pressed = true;
            }
        }
        
        if (special >= (SPECIAL_COST * 2) && point_distance(x, y, farthestBag.x, farthestBag.y) >= 160)
            fire2pressed = true;
    }
}

if (SPECIAL_ACTION == SA_QUAKE)
{
    var quakeIndex = 0;
    
    if (is_array(opponents))
    {
        for (var i = 0; i < numOpponents; i++)
        {
            if (verify(opponents[i]))
            {
                if (!opponents[i].jumping && !opponents[i].knockDownTimer)
                    quakeIndex++;
                
                if (opponents[i].hasBeanbag)
                    quakeIndex++;
                
                if (opponents[i].throwing)
                    quakeIndex++;
            }
        }
    }
    
    if (verify(teammate))
    {
        if (teammate.hasBeanbag)
            quakeIndex++;
    }
    
    if (instance_number(o43_Gatorade) > 0)
        quakeIndex++;
    
    if (quakeIndex >= (o43_Game.bagsInPlay + 2))
        fire2pressed = true;
}

if (SPECIAL_ACTION == SA_BALLOON)
{
    if (instance_number(o43_WaterPuddle) < 4)
    {
        if (is_array(opponents))
        {
            for (var i = 0; i < numOpponents; i++)
            {
                if (abs(opponents[i].x - 192) > 16)
                {
                    if (team == 1)
                    {
                        if (instance_place(x + 144, y, opponents[i]))
                            fire2pressed = true;
                    }
                    
                    if (team == 2)
                    {
                        if (instance_place(x - 144, y, opponents[i]))
                            fire2pressed = true;
                    }
                }
            }
        }
    }
}

if (SPECIAL_ACTION == 4)
{
    var repelIndex = 0;
    
    with (o43_BeanbagSliding)
    {
        if (deltaX < 0 && other.team == 1)
            repelIndex++;
        
        if (deltaX > 0 && other.team == 2)
            repelIndex++;
    }
    
    with (o43_SpecialFlaming)
    {
        if (deltaX < 0 && other.team == 1)
            repelIndex++;
        
        if (deltaX > 0 && other.team == 2)
            repelIndex++;
    }
    
    with (o43_SpecialBomb)
    {
        if (deltaX < 0 && other.team == 1)
            repelIndex += 3;
        
        if (deltaX > 0 && other.team == 2)
            repelIndex += 3;
    }
    
    with (o43_SpecialWave)
    {
        if (deltaX < 0 && other.team == 1)
            repelIndex += 3;
        
        if (deltaX > 0 && other.team == 2)
            repelIndex += 3;
    }
    
    with (o43_SpecialBoomerang)
    {
        if (deltaX < 0 && other.team == 1)
            repelIndex++;
        
        if (deltaX > 0 && other.team == 2)
            repelIndex++;
    }
    
    if (is_array(opponents))
    {
        for (var i = 0; i < numOpponents; i++)
        {
            with (o43_Beanbag)
            {
                if (collision_line(x, y, 384, y, other.opponents[i], false, true) && other.team == 1)
                    repelIndex++;
                
                if (collision_line(x, y, 0, y, other.opponents[i], false, true) && other.team == 2)
                    repelIndex++;
            }
            
            if (opponents[i].throwing)
                repelIndex++;
        }
    }
    
    if (instance_number(o43_Gatorade) == 0)
        repelIndex++;
    
    if (repelIndex >= (o43_Game.bagsInPlay + 1))
        fire2pressed = true;
}

if (SPECIAL_ACTION == SA_MAGNET)
{
    var magIndex = 0;
    
    if (is_array(opponents))
    {
        for (var i = 0; i < numOpponents; i++)
        {
            if (verify(opponents[i]))
            {
                if (opponents[i].hasBeanbag)
                    magIndex++;
            }
        }
    }
    
    with (o43_Gatorade)
    {
        if (other.team == 1 && x >= 192)
            magIndex++;
        
        if (other.team == 2 && x <= 192)
            magIndex++;
    }
    
    with (o43_Beanbag)
    {
        if (other.team == 1 && x >= 192)
            magIndex++;
        
        if (other.team == 2 && x <= 192)
            magIndex++;
    }
    
    if (magIndex >= o43_Game.bagsInPlay)
        fire2pressed = true;
}
