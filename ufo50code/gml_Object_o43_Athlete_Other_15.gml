knockDownTimer = KNOCKDOWN_TIME;
throwing = false;
pickingUp = false;
releasing = false;
jumping = false;
jumpDelta = 0;

if (hasBeanbag)
{
    hasBeanbag--;
    justDroppedTimer = 15;
    var droppedBag, beanDir;
    
    if (team == 1)
    {
        droppedBag = instance_create(x + 8, y + 12, o43_BeanbagSliding);
        beanDir = scrChoose(RIGHT, UP_RIGHT, DOWN_RIGHT);
    }
    else
    {
        droppedBag = instance_create(x - 8, y + 12, o43_BeanbagSliding);
        beanDir = scrChoose(LEFT, UP_LEFT, DOWN_LEFT);
    }
    
    with (droppedBag)
    {
        var moveForward;
        
        do
        {
            moveForward = false;
            var otherBag = instance_place(x, y, o43__CourtObject);
            
            if (verify(otherBag))
            {
                if (SCORE_OBJECT)
                    moveForward = true;
            }
            
            if (moveForward && other.team == 1)
            {
                aX++;
                x++;
            }
            
            if (moveForward && other.team == 2)
            {
                aX--;
                y--;
            }
        }
        until (!moveForward);
        
        thrower = other.id;
        team = other.team;
        SCORE_OBJECT = false;
        var quakeHappening = false;
        
        with (o43_Athlete)
        {
            if (verify(impact))
                quakeHappening = true;
        }
        
        if (!quakeHappening)
            scrJTopDown_Accelerate(id, beanDir, scrIRandomRange(1, 3), 1, 0);
        else
            scrJTopDown_Accelerate(id, beanDir, 3, 1, 0);
    }
}
