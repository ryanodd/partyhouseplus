if (!ver(o04_Game))
    exit;

if (state == PATROL)
{
    blocked = false;
    
    if (moveDirection == UP && instance_position(x, y - 16, o04__Wall))
        blocked = true;
    
    if (moveDirection == DOWN && instance_position(x, y + 16, o04__Wall))
        blocked = true;
    
    if (moveDirection == LEFT && instance_position(x - 16, y, o04__Wall))
        blocked = true;
    
    if (moveDirection == RIGHT && instance_position(x + 16, y, o04__Wall))
        blocked = true;
    
    var sight = false;
    var qX = (floor(x / 16) * 16) + 8;
    var qY = (floor(y / 16) * 16) + 8;
    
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
            scrSfx(o04_Game.soundSpotted, 78);
            muteBGM();
            alerted = true;
            o04_Liz.sense = true;
            o04_Liz.spotted = true;
            o04_Liz.spottedBy = id;
            state = ALERT;
        }
    }
}
else if (state == ALERT)
{
    if (tAlertDly < 30)
    {
        tAlertDly++;
        exit;
    }
    
    if (alertTimer)
    {
        alertTimer -= 4;
        
        if (alertTimer >= 16)
        {
            if (moveDirection == UP)
                y -= 4;
            
            if (moveDirection == DOWN)
                y += 4;
            
            if (moveDirection == LEFT)
                x -= 4;
            
            if (moveDirection == RIGHT)
                x += 4;
        }
    }
    
    if (!alertTimer && ver(o04_Liz))
    {
        if (jumpSound == 0)
        {
            scrSfx(o04_Game.soundFrogA, 70);
            jumpSound = 1;
        }
        else
        {
            scrSfx(o04_Game.soundFrogB, 70);
            jumpSound = 0;
        }
        
        alertTimer = 48;
        deltaX = abs(o04_Liz.x - x);
        deltaY = abs(o04_Liz.y - y);
        
        if (deltaX <= 16 && deltaY <= 16)
            alertTimer = 32;
        
        if (deltaY == deltaX)
        {
            n = scrIRandom(1);
            
            if (n == 1)
                deltaY += 1;
            else
                deltaX += 1;
        }
        
        if (deltaY > deltaX)
        {
            if (o04_Liz.y < y)
                moveDirection = UP;
            
            if (o04_Liz.y >= y)
                moveDirection = DOWN;
        }
        else
        {
            if (o04_Liz.x < x)
                moveDirection = LEFT;
            
            if (o04_Liz.x >= x)
                moveDirection = RIGHT;
        }
        
        if (moveDirection == UP)
        {
            if (instance_place(x, y - 32, o04__Wall) || instance_place(x, y - 16, o04__Wall) || y <= 24)
            {
                if (!instance_place(x, y - 16, o04__Wall) && y > 8)
                {
                    alertTimer = 32;
                }
                else
                {
                    n = scrIRandom(1);
                    alertTimer = 32;
                    
                    if (n == 1 && !instance_place(x - 16, y, o04__Wall) && x > 8)
                        moveDirection = LEFT;
                    else if (!instance_place(x + 16, y, o04__Wall) && x < 376)
                        moveDirection = RIGHT;
                    else
                        alertTimer = 0;
                }
            }
        }
        else if (moveDirection == DOWN)
        {
            if (instance_place(x, y + 32, o04__Wall) || instance_place(x, y + 16, o04__Wall) || y >= 184)
            {
                if (!instance_place(x, y + 16, o04__Wall) && y < 176)
                {
                    alertTimer = 32;
                }
                else
                {
                    n = scrIRandom(1);
                    alertTimer = 32;
                    
                    if (n == 1 && !instance_place(x - 16, y, o04__Wall) && x > 8)
                        moveDirection = LEFT;
                    else if (!instance_place(x + 16, y, o04__Wall) && x < 376)
                        moveDirection = RIGHT;
                    else
                        alertTimer = 0;
                }
            }
        }
        else if (moveDirection == LEFT)
        {
            if (instance_place(x - 32, y, o04__Wall) || instance_place(x - 16, y, o04__Wall) || x <= 24)
            {
                if (!instance_place(x - 16, y, o04__Wall) && x > 8)
                {
                    alertTimer = 32;
                }
                else
                {
                    n = scrIRandom(1);
                    alertTimer = 32;
                    
                    if (n == 1 && !instance_place(x, y - 16, o04__Wall) && y > 8)
                        moveDirection = UP;
                    else if (!instance_place(x, y + 16, o04__Wall) && y < 176)
                        moveDirection = DOWN;
                    else
                        alertTimer = 0;
                }
            }
        }
        else if (moveDirection == RIGHT)
        {
            if (instance_position(x + 32, y, o04__Wall) || instance_position(x + 16, y, o04__Wall) || x >= 360)
            {
                if (!instance_place(x + 16, y, o04__Wall) && x < 376)
                {
                    alertTimer = 32;
                }
                else
                {
                    n = scrIRandom(1);
                    alertTimer = 32;
                    
                    if (n == 1 && !instance_place(x, y - 16, o04__Wall) && y > 8)
                        moveDirection = UP;
                    else if (!instance_place(x, y + 16, o04__Wall) && y < 176)
                        moveDirection = DOWN;
                    else
                        alertTimer = 0;
                }
            }
        }
    }
}

if (ver(instance_position(x, y, o04_Liz)) && (state == PATROL || state == ALERT))
{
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
