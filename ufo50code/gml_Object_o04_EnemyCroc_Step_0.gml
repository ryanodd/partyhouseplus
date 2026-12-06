if (!ver(o04_Game))
    exit;

if (state == PATROL)
{
    if (patrolTimer)
    {
        patrolTimer -= 1;
        
        if (moveDirection == UP)
            y -= PATROL_SPEED;
        
        if (moveDirection == DOWN)
            y += PATROL_SPEED;
        
        if (moveDirection == LEFT)
            x -= PATROL_SPEED;
        
        if (moveDirection == RIGHT)
            x += PATROL_SPEED;
    }
    else
    {
        repeat (3)
        {
            if (moveDirection == UP)
            {
                if (collision_point(x, y - 16, o04__Wall, 0, 1) || y <= 8)
                    moveDirection += turnAmount;
            }
            
            if (moveDirection == DOWN)
            {
                if (collision_point(x, y + 16, o04__Wall, 0, 1) || y >= 176)
                    moveDirection += turnAmount;
            }
            
            if (moveDirection == LEFT)
            {
                if (collision_point(x - 16, y, o04__Wall, 0, 1) || x <= 8)
                    moveDirection += turnAmount;
            }
            
            if (moveDirection == RIGHT)
            {
                if (collision_point(x + 16, y, o04__Wall, 0, 1) || x >= 376)
                    moveDirection += turnAmount;
            }
            
            if (moveDirection >= 360)
                moveDirection -= 360;
            
            if (moveDirection < 0)
                moveDirection += 360;
        }
        
        if (!alerted)
            patrolTimer = 16 / PATROL_SPEED;
        else
            state = ALERT;
    }
    
    var sight = false;
    var centerX = x;
    var centerY = y;
    
    if (moveDirection == LEFT)
        centerX -= 8;
    
    if (moveDirection == RIGHT)
        centerX += 8;
    
    if (moveDirection == DOWN)
        centerY += 8;
    
    if (moveDirection == UP)
        centerY -= 8;
    
    var qX = (floor(centerX / 16) * 16) + 8;
    var qY = (floor(centerY / 16) * 16) + 8;
    blocked = false;
    
    if (moveDirection == UP && collision_line(x, y, qX, qY - 16, o04__Wall, 0, 1))
        blocked = true;
    
    if (moveDirection == DOWN && collision_line(x, y, qX, qY + 16, o04__Wall, 0, 1))
        blocked = true;
    
    if (moveDirection == LEFT && collision_line(x, y, qX - 16, qY, o04__Wall, 0, 1))
        blocked = true;
    
    if (moveDirection == RIGHT && collision_line(x, y, qX + 16, qY, o04__Wall, 0, 1))
        blocked = true;
    
    if (ver(o04_Liz))
    {
        var lizX = (floor(o04_Liz.x / 16) * 16) + 8;
        var lizY = (floor(o04_Liz.y / 16) * 16) + 8;
        
        if (scr04_CanSee(moveDirection, qX, qY, lizX, lizY) && !o04_Liz.safe && !blocked)
            sight = true;
    }
    
    if (ver(o04_Baby))
    {
        if (o04_Baby.rescued)
        {
            var babyX = (floor(o04_Baby.x / 16) * 16) + 8;
            var babyY = (floor(o04_Baby.y / 16) * 16) + 8;
            
            if (scr04_CanSee(moveDirection, qX, qY, babyX, babyY) && !o04_Baby.safe && !blocked)
                sight = true;
        }
    }
    
    if (sight && !alerted && ver(o04_Liz))
    {
        if (!o04_Liz.moveTimer && !o04_Liz.spotted)
        {
            muteBGM();
            scrSfx(o04_Game.soundSpotted, 78);
            alerted = true;
            o04_Liz.sense = true;
            o04_Liz.spotted = true;
            o04_Liz.spottedBy = id;
        }
    }
    
    if (collision_rectangle(x - 8, y - 8, x + 7, y + 7, o04_Baby, 0, 0) && ver(o04_Liz) && !alerted)
    {
        if (!o04_Liz.spotted)
        {
            muteBGM();
            scrSfx(o04_Game.soundSpotted, 78);
            alerted = true;
            o04_Liz.sense = true;
            o04_Liz.spotted = true;
            o04_Liz.spottedBy = id;
        }
    }
}
else if (state == ALERT)
{
    if (ver(o04_Liz))
    {
        if (tStep++ >= 8)
        {
            tStep = 0;
            scrSfx(o04_Game.soundCroc, 70);
        }
        
        var lizX = (floor(o04_Liz.x / 16) * 16) + 8;
        var lizY = (floor(o04_Liz.y / 16) * 16) + 8;
        scr04_MoveAtTarget(lizX, lizY, 2, true);
    }
}

if (collision_rectangle(x - 8, y - 8, x + 7, y + 7, o04_Liz, 0, 0) && !instance_place(x, y, o04_Log) && !instance_place(x, y, o04_LogV) && (state == PATROL || state == ALERT))
{
    muteBGM();
    scrSfx(o04_Game.soundEaten, 80);
    
    with (o04_Game)
        matchOver = DIED;
    
    with (o04_Liz)
        instance_destroy();
    
    state = EATING;
    image_index = 0;
}

if (state == EATING && (image_index + image_speed) >= image_number)
    state = STOPPED;
