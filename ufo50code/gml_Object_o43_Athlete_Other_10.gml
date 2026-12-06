scrInputClear();
aiTimer += scrIRandomRange(1, 3);
target = -4;

if (numBags > 0 && !scr43_HandsFull(id))
{
    var waitingForBoomerang = false;
    
    with (o43_SpecialBoomerang)
    {
        if (home == other.id)
            waitingForBoomerang = true;
    }
    
    if (!waitingForBoomerang)
    {
        var shortestDistance = 2000;
        var closestBagIndex = 0;
        
        for (var i = 0; i < numBags; i++)
        {
            var distToBag = point_distance(x, y, beanbagsAvail[i].x, beanbagsAvail[i].y - 12);
            
            if (distToBag < shortestDistance)
            {
                shortestDistance = distToBag;
                closestBagIndex = i;
            }
        }
        
        target = beanbagsAvail[closestBagIndex];
        
        if (verify(teammate))
        {
            if (numBags == 1 && !scr43_HandsFull(teammate))
            {
                var distToBag = point_distance(x, y, beanbagsAvail[0].x, beanbagsAvail[0].y - 12);
                var tmDistToBag = point_distance(teammate.x, teammate.y, beanbagsAvail[0].x, beanbagsAvail[0].y - 12);
                
                if (distToBag < tmDistToBag)
                    target = beanbagsAvail[0];
                else
                    target = -4;
            }
        }
    }
}

if (numGators > 0 && !hasBeanbag)
{
    var shortestDistance = 2000;
    var closestGatorIndex = 0;
    
    for (var i = 0; i < numGators; i++)
    {
        var distToGator = point_distance(x, y, gatorsAvail[i].x, gatorsAvail[i].y - 12);
        
        if (distToGator < shortestDistance)
        {
            shortestDistance = distToGator;
            closestGatorIndex = i;
        }
    }
    
    var closestGator = gatorsAvail[closestGatorIndex];
    var tmDistToGator;
    
    if (verify(teammate))
    {
        tmDistToGator = point_distance(teammate.x, teammate.y, closestGator.x, closestGator.y - 12);
        
        if (scr43_HandsFull(teammate))
            tmDistToGator = 1000;
        
        if (teammate.SPECIAL_TRAIT == TRAIT_SHARE_DRINK)
            tmDistToGator = 0;
        
        if ((teammate.SPECIAL_TRAIT == TRAIT_MONKEY || teammate.SPECIAL_TRAIT == TRAIT_ROBOT) && SPECIAL_TRAIT != TRAIT_SHARE_DRINK)
            tmDistToGator = 0;
    }
    else
    {
        tmDistToGator = 5000;
    }
    
    if (SPECIAL_TRAIT == TRAIT_SHARE_DRINK)
        shortestDistance = 0;
    
    if (SPECIAL_TRAIT == TRAIT_MONKEY || SPECIAL_TRAIT == TRAIT_ROBOT)
    {
        if (ver(teammate))
        {
            if (teammate.SPECIAL_TRAIT != TRAIT_SHARE_DRINK)
                shortestDistance = 0;
        }
    }
    
    if (shortestDistance < tmDistToGator)
    {
        if (shortestDistance <= 48 && verify(target))
            target = closestGator;
        else if (!verify(target))
            target = closestGator;
    }
}

if ((SPECIAL_TRAIT == TRAIT_PUSH || SPECIAL_TRAIT == TRAIT_ROBOT) && AILevel >= 1)
{
    if (is_array(opponents))
    {
        for (var i = 0; i < numOpponents; i++)
        {
            if ((team == 1 && opponents[i].x <= 206 && !opponents[i].knockDownTimer) || (team == 2 && opponents[i].x >= 178 && !opponents[i].knockDownTimer))
                target = opponents[i];
        }
    }
}

var goingForBag = false;

if (verify(target))
{
    if (target.object_index == o43_Beanbag)
        goingForBag = true;
}

if (humanTeam)
{
    if (aiDirection != 0 && (deltaX != 0 || deltaY != 0) && !jumping && SPECIAL_TRAIT != TRAIT_RUN_FASTER)
    {
        var xShift = 3 * dcos((aiDirection - 1) * 45);
        var yShift = -3 * dsin((aiDirection - 1) * 45);
        
        if (!instance_place(x, y, o43_WaterPuddle) && instance_place(x + xShift, y + yShift, o43_WaterPuddle))
        {
            aiDirection += 4;
            
            if (aiDirection > 8)
                aiDirection -= 8;
        }
    }
    
    if (aiDirection != 0 && (deltaX != 0 || deltaY != 0) && !jumping)
    {
        var xShift = 3 * dcos((aiDirection - 1) * 45);
        var yShift = -3 * dsin((aiDirection - 1) * 45);
        
        if (!instance_place(x, y, o43_BananaPeel) && instance_place(x + xShift, y + yShift, o43_BananaPeel))
        {
            aiDirection += 4;
            
            if (aiDirection > 8)
                aiDirection -= 8;
        }
    }
}

var freq;

if (AILevel == 2)
    freq = 29;
else if (AILevel == 1)
    freq = 77;
else if (AILevel == 0)
    freq = 127;

if ((aiTimer % freq) == 0 && !aiFire2Timer && !jumping && verify(bbThreat))
{
    aiFire2Timer = 5;
    fire2pressed = true;
    fire2 = true;
}

if (!jumping && special >= SPECIAL_COST && !hasBeanbag && !hovering)
{
    if (AILevel == 2)
        event_user(4);
    else if ((aiTimer % 53) == 0)
        fire2pressed = true;
}

if (jumping && round(jumpDelta) == 10 && SPECIAL_COST && !hasBeanbag && !hovering)
{
    if (AILevel == 2)
        event_user(4);
    else if (scrIRandomRange(1, 6) == 1)
        fire2pressed = true;
}

if ((aiTimer % 11) == 0 && throwing)
{
    if ((throwTimer + aiFire2Timer) >= THROW_CHARGE_TIME_4 && special >= SPECIAL_COST)
    {
        if (SPECIAL_THROW == ST_FLAMING)
            testSprite = s43_SpecialFlaming;
        else if (SPECIAL_THROW == ST_BOMB)
            testSprite = s43_SpecialBomb;
        else if (SPECIAL_THROW == ST_BOOMERANG)
            testSprite = s43_SpecialBoomerang;
        else if (SPECIAL_THROW == ST_WAVE)
            testSprite = s43_SpecialWave;
        else if (SPECIAL_THROW == ST_BANANA)
            testSprite = s43_SpecialBanana;
        else
            testSprite = s43_BeanbagTester;
    }
    else
    {
        testSprite = s43_BeanbagTester;
    }
    
    if (team == 1)
    {
        var testBag = instance_create(x + 8, y + 12, o43_BeanbagTester);
        
        if (verify(testBag))
        {
            testBag.thrower = id;
            testBag.origin = id;
            testBag.throwerTeam = team;
            testBag.initialDir = RIGHT;
            testBag.sprite_index = testSprite;
            scrJTopDown_Accelerate(testBag, RIGHT, 15, 1, 0);
        }
        
        testBag = instance_create(x + 8, y + 12, o43_BeanbagTester);
        
        if (verify(testBag))
        {
            testBag.thrower = id;
            testBag.origin = id;
            testBag.throwerTeam = team;
            testBag.initialDir = UP_RIGHT - 0.5;
            testBag.sprite_index = testSprite;
            scrJTopDown_Accelerate(testBag, UP_RIGHT - 0.5, 15, 1, 0);
        }
        
        testBag = instance_create(x + 8, y + 12, o43_BeanbagTester);
        
        if (verify(testBag))
        {
            testBag.thrower = id;
            testBag.origin = id;
            testBag.throwerTeam = team;
            testBag.initialDir = DOWN_RIGHT + 0.5;
            testBag.sprite_index = testSprite;
            scrJTopDown_Accelerate(testBag, DOWN_RIGHT + 0.5, 15, 1, 0);
        }
        
        testBag = instance_create(x + 8, y + 12, o43_BeanbagTester);
        
        if (verify(testBag))
        {
            testBag.thrower = id;
            testBag.origin = id;
            testBag.throwerTeam = team;
            testBag.initialDir = UP_RIGHT;
            testBag.sprite_index = testSprite;
            scrJTopDown_Accelerate(testBag, UP_RIGHT, 15, 1, 0);
        }
        
        testBag = instance_create(x + 8, y + 12, o43_BeanbagTester);
        
        if (verify(testBag))
        {
            testBag.thrower = id;
            testBag.origin = id;
            testBag.throwerTeam = team;
            testBag.initialDir = DOWN_RIGHT;
            testBag.sprite_index = testSprite;
            scrJTopDown_Accelerate(testBag, DOWN_RIGHT, 15, 1, 0);
        }
    }
    
    if (team == 2)
    {
        var testBag = instance_create(x - 8, y + 12, o43_BeanbagTester);
        
        if (verify(testBag))
        {
            testBag.thrower = id;
            testBag.origin = id;
            testBag.throwerTeam = team;
            testBag.initialDir = LEFT;
            testBag.sprite_index = testSprite;
            scrJTopDown_Accelerate(testBag, LEFT, 15, 1, 0);
        }
        
        testBag = instance_create(x - 8, y + 12, o43_BeanbagTester);
        
        if (verify(testBag))
        {
            testBag.thrower = id;
            testBag.origin = id;
            testBag.throwerTeam = team;
            testBag.initialDir = UP_LEFT + 0.5;
            testBag.sprite_index = testSprite;
            scrJTopDown_Accelerate(testBag, UP_LEFT + 0.5, 15, 1, 0);
        }
        
        testBag = instance_create(x - 8, y + 12, o43_BeanbagTester);
        
        if (verify(testBag))
        {
            testBag.thrower = id;
            testBag.origin = id;
            testBag.throwerTeam = team;
            testBag.initialDir = DOWN_LEFT + 0.5;
            testBag.sprite_index = testSprite;
            scrJTopDown_Accelerate(testBag, DOWN_LEFT - 0.5, 15, 1, 0);
        }
        
        testBag = instance_create(x - 8, y + 12, o43_BeanbagTester);
        
        if (verify(testBag))
        {
            testBag.thrower = id;
            testBag.origin = id;
            testBag.throwerTeam = team;
            testBag.initialDir = UP_LEFT;
            testBag.sprite_index = testSprite;
            scrJTopDown_Accelerate(testBag, UP_LEFT, 15, 1, 0);
        }
        
        testBag = instance_create(x - 8, y + 12, o43_BeanbagTester);
        
        if (verify(testBag))
        {
            testBag.thrower = id;
            testBag.origin = id;
            testBag.throwerTeam = team;
            testBag.initialDir = DOWN_LEFT;
            testBag.sprite_index = testSprite;
            scrJTopDown_Accelerate(testBag, DOWN_LEFT, 15, 1, 0);
        }
    }
}

if (releasing)
{
    with (o43_BeanbagTester)
    {
        if (thrower == other.id)
            instance_destroy();
    }
}

if (throwing)
{
    var mostHits = 0;
    var beanDir = scrChoose(UP_LEFT, DOWN_LEFT, UP_LEFT + 0.5, DOWN_LEFT - 0.5, LEFT);
    
    with (o43_BeanbagTester)
    {
        if (origin == other.id)
        {
            if (hits >= mostHits)
            {
                mostHits = hits;
                beanDir = initialDir;
            }
        }
    }
    
    if (beanDir == LEFT)
        aiDirection = LEFT;
    
    if (beanDir == UP_LEFT)
        aiDirection = UP;
    
    if (beanDir == DOWN_LEFT)
        aiDirection = DOWN;
    
    if (beanDir == (UP_LEFT + 0.5))
        aiDirection = UP_LEFT;
    
    if (beanDir == (DOWN_LEFT - 0.5))
        aiDirection = DOWN_LEFT;
    
    if (beanDir == RIGHT)
        aiDirection = RIGHT;
    
    if (beanDir == UP_RIGHT)
        aiDirection = UP;
    
    if (beanDir == DOWN_RIGHT)
        aiDirection = DOWN;
    
    if (beanDir == (UP_RIGHT - 0.5))
        aiDirection = UP_RIGHT;
    
    if (beanDir == (DOWN_RIGHT + 0.5))
        aiDirection = DOWN_RIGHT;
    
    if (AILevel == 2)
    {
        if (verify(teammate))
        {
            if (aiFire2Timer <= 2 && teammate.releasing)
                aiFire2Timer += 12;
        }
    }
    
    if (aiFire2Timer == 1)
    {
        var denom;
        
        if (AILevel == 2)
            denom = 20;
        else if (AILevel == 1)
            denom = 4;
        else if (AILevel == 0)
            denom = 3;
        
        if (scrIRandomRange(1, denom) == 1)
        {
            if (team == 1)
            {
                if (aiDirection == RIGHT)
                    aiDirection = scrChoose(UP_RIGHT, DOWN_RIGHT);
                else if (aiDirection == UP_RIGHT)
                    aiDirection = scrChoose(UP, RIGHT);
                else if (aiDirection == DOWN_RIGHT)
                    aiDirection = scrChoose(DOWN, RIGHT);
                else if (aiDirection == UP)
                    aiDirection = UP_RIGHT;
                else if (aiDirection == DOWN)
                    aiDirection = DOWN_RIGHT;
            }
            
            if (team == 2)
            {
                if (aiDirection == LEFT)
                    aiDirection = scrChoose(UP_LEFT, DOWN_LEFT);
                else if (aiDirection == UP_LEFT)
                    aiDirection = scrChoose(UP, LEFT);
                else if (aiDirection == DOWN_LEFT)
                    aiDirection = scrChoose(DOWN, LEFT);
                else if (aiDirection == UP)
                    aiDirection = UP_LEFT;
                else if (aiDirection == DOWN)
                    aiDirection = DOWN_LEFT;
            }
        }
        
        var blocker = -4;
        
        if (AILevel >= 1)
        {
            if (team == 1)
            {
                blocker = collision_rectangle(bbox_left, bbox_top - 8, x + 24, y + 14, teammate, 0, 1);
                
                if (!blocker && SPECIAL_TRAIT != TRAIT_LOB_BAGS && SPECIAL_TRAIT != TRAIT_ROBOT)
                    blocker = collision_rectangle(x + 8, y + 6, x + 24, y + 18, o43_Gatorade, 0, 1);
                
                if (!blocker && SPECIAL_TRAIT != TRAIT_LOB_BAGS && SPECIAL_TRAIT != TRAIT_ROBOT)
                    blocker = collision_rectangle(x + 8, y + 6, x + 24, y + 18, o43_Beanbag, 0, 1);
            }
            else if (team == 2)
            {
                blocker = collision_rectangle(x - 24, bbox_top - 8, bbox_right, y + 14, teammate, 0, 1);
                
                if (!blocker && SPECIAL_TRAIT != TRAIT_LOB_BAGS && SPECIAL_TRAIT != TRAIT_ROBOT)
                    blocker = collision_rectangle(x - 24, y + 6, x - 8, y + 18, o43_Gatorade, 0, 1);
                
                if (!blocker && SPECIAL_TRAIT != TRAIT_LOB_BAGS && SPECIAL_TRAIT != TRAIT_ROBOT)
                    locker = collision_rectangle(x - 24, y + 6, x - 8, y + 18, o43_Beanbag, 0, 1);
            }
        }
        
        if (verify(blocker))
        {
            if (verify(teammate))
            {
                if (!humanTeam && !scr43_HandsFull(teammate) && !teammate.pickingUp && !teammate.knockDownTimer && SPECIAL_TRAIT != TRAIT_NEVER_DROP && SPECIAL_TRAIT != TRAIT_MONKEY)
                {
                    var waitingForBoomerang = false;
                    
                    with (o43_SpecialBoomerang)
                    {
                        if (team == other.team)
                            waitingForBoomerang = true;
                    }
                    
                    if (!waitingForBoomerang)
                    {
                        throwing = false;
                        throwTimer = 0;
                        disableMovement = false;
                        aiFire2Timer = 0;
                        aiFire2pressed = false;
                        aiFire1Timer = 3;
                        fire1pressed = true;
                        fire1 = true;
                    }
                }
                else
                {
                    aiFire1Timer = 3;
                    fire1pressed = true;
                    fire1 = true;
                }
            }
            else
            {
                aiFire1Timer = 3;
                fire1pressed = true;
                fire1 = true;
            }
        }
        
        if (mostHits <= 0)
        {
            if (verify(teammate))
            {
                if (!humanTeam && !scr43_HandsFull(teammate) && !teammate.pickingUp && !teammate.knockDownTimer && SPECIAL_TRAIT != TRAIT_NEVER_DROP && SPECIAL_TRAIT != TRAIT_MONKEY)
                {
                    var waitingForBoomerang = false;
                    
                    with (o43_SpecialBoomerang)
                    {
                        if (team == other.team)
                            waitingForBoomerang = true;
                    }
                    
                    if (!waitingForBoomerang)
                    {
                        throwing = false;
                        throwTimer = 0;
                        disableMovement = false;
                        aiFire2Timer = 0;
                        aiFire2pressed = false;
                        aiFire1Timer = 3;
                        fire1pressed = true;
                        fire1 = true;
                    }
                }
                else
                {
                    aiFire1Timer = 3;
                    fire1pressed = true;
                    fire1 = true;
                }
            }
            else
            {
                aiFire1Timer = 3;
                fire1pressed = true;
                fire1 = true;
            }
        }
    }
}

freq = 53;

if (SPECIAL_TRAIT == TRAIT_CHARGE_FASTER || SPECIAL_TRAIT == TRAIT_ROBOT)
    freq = 26;

if ((aiTimer % freq) == 0 && !aiFire2Timer && hasBeanbag && !jumping && !goingForBag)
{
    if (AILevel >= 1 && team == 1 && collision_rectangle(bbox_left, bbox_top - 16, 192, bbox_bottom + 16, teammate, false, true))
    {
    }
    else if (AILevel >= 1 && team == 2 && collision_rectangle(192, bbox_top - 16, bbox_right, bbox_bottom + 16, teammate, false, true))
    {
    }
    else
    {
        if (team == 1)
        {
            if (x <= 160)
                aiFire2Timer = scrChoose(THROW_CHARGE_TIME_3, THROW_CHARGE_TIME_4, THROW_CHARGE_TIME_4);
            else if (special >= SPECIAL_COST)
                aiFire2Timer = THROW_CHARGE_TIME_4;
            else
                aiFire2Timer = scrChoose(THROW_CHARGE_TIME_1, THROW_CHARGE_TIME_2, THROW_CHARGE_TIME_3, THROW_CHARGE_TIME_4, THROW_CHARGE_TIME_4, THROW_CHARGE_TIME_4);
        }
        
        if (team == 2)
        {
            if (x >= 224)
                aiFire2Timer = scrChoose(THROW_CHARGE_TIME_3, THROW_CHARGE_TIME_4, THROW_CHARGE_TIME_4);
            else if (special >= SPECIAL_COST)
                aiFire2Timer = THROW_CHARGE_TIME_4;
            else
                aiFire2Timer = scrChoose(THROW_CHARGE_TIME_1, THROW_CHARGE_TIME_2, THROW_CHARGE_TIME_3, THROW_CHARGE_TIME_4, THROW_CHARGE_TIME_4, THROW_CHARGE_TIME_4);
        }
        
        fire2pressed = true;
        fire2 = true;
    }
}

if (AILevel >= 2)
{
    if (is_array(opponents))
    {
        for (var i = 0; i < numOpponents; i++)
        {
            if (!throwing && !jumping && hasBeanbag && !goingForBag)
            {
                if (opponents[i].knockDownTimer && opponents[i].SPECIAL_TRAIT != TRAIT_STANDUP_FASTER)
                {
                    aiFire2Timer = THROW_CHARGE_TIME_3;
                    fire2pressed = true;
                    fire2 = true;
                }
                
                if (opponents[i].pickupTimer == 1 && abs(opponents[i].x - 192) <= 32 && opponents[i].SPECIAL_TRAIT != TRAIT_PICKUP_FASTER && opponents[i].SPECIAL_TRAIT != TRAIT_ROBOT)
                {
                    aiFire2Timer = THROW_CHARGE_TIME_2;
                    fire2pressed = true;
                    fire2 = true;
                }
                
                var bagYouThrewOnCourt = false;
                
                with (o43_BeanbagSliding)
                {
                    if (thrower == other.id)
                        bagYouThrewOnCourt = true;
                }
                
                if (bagYouThrewOnCourt)
                {
                    aiFire2Timer = THROW_CHARGE_TIME_3;
                    fire2pressed = true;
                    fire2 = true;
                }
            }
            
            if (throwTimer >= (THROW_CHARGE_TIME_2 - 2))
            {
                if (opponents[i].throwTimer == 10)
                    aiFire2Timer = 3;
            }
        }
    }
}

if (instance_place(x, y, o43_Gatorade) && !aiFire2Timer && !hasBeanbag && !jumping)
{
    aiFire2Timer = 5;
    fire2pressed = true;
    fire2 = true;
}

if (instance_place(x, y, o43_Beanbag) && !scr43_HandsFull(id) && !aiFire2Timer && !jumping)
{
    var waitingForBoomerang = false;
    
    with (o43_SpecialBoomerang)
    {
        if (home == other.id)
            waitingForBoomerang = true;
    }
    
    if (!waitingForBoomerang)
    {
        aiFire2Timer = 30;
        fire2pressed = true;
        fire2 = true;
    }
}

freq = 7;

if (SPECIAL_TRAIT == TRAIT_RUN_FASTER || SPECIAL_TRAIT == TRAIT_MONKEY)
    freq = 4;

if ((aiTimer % freq) == 0 && !throwing && !jumping)
{
    if (verify(target))
    {
        var targetX = target.x;
        var targetY;
        
        if (target.object_index != o43_Athlete)
            targetY = target.y - 12;
        else
            targetY = target.y;
        
        aiDirection = scrJTopDown_AimAt(id, targetX, targetY, 0);
    }
}

if ((aiTimer % 107) == 0 && !throwing && !verify(target))
    aiDirection = false;

if ((aiTimer % 27) == 0 && !throwing && !jumping && !verify(target))
{
    var targetQuadX = !tmQuadX;
    var targetQuadY = !tmQuadY;
    
    if (SPECIAL_TRAIT == TRAIT_PUSH || SPECIAL_TRAIT == TRAIT_ROBOT || SPECIAL_TRAIT == TRAIT_CROSS_LINE)
    {
        if (team == 1)
            targetQuadX = 1;
        
        if (team == 2)
            targetQuadX = 0;
    }
    
    var targetX = ((targetQuadX * 80) + (team * 160)) - 88;
    
    if (team == 1)
        targetX += scrIRandomRange(-16, 0);
    
    if (team == 2)
        targetX += scrIRandomRange(0, 16);
    
    var targetY = (targetQuadY * 64) + 96 + scrIRandomRange(-16, 0);
    
    if (hasBeanbag && team == 1)
    {
        if (targetQuadX == 0)
            targetX += 48;
        else
            targetX += 16;
    }
    
    if (hasBeanbag && team == 2)
    {
        if (targetQuadX == 1)
            targetX -= 48;
        else
            targetX -= 16;
    }
    
    aiDirection = scrJTopDown_AimAt(id, targetX, targetY, 0);
}

if (x <= LEFT_BOUNDARY && (aiDirection == LEFT || aiDirection == UP_LEFT || aiDirection == DOWN_LEFT))
    aiDirection = scrChoose(RIGHT, UP_RIGHT, DOWN_RIGHT);

if (x >= RIGHT_BOUNDARY && (aiDirection == RIGHT || aiDirection == UP_RIGHT || aiDirection == DOWN_RIGHT))
    aiDirection = scrChoose(LEFT, UP_LEFT, DOWN_LEFT);

if (y <= TOP_BOUNDARY && (aiDirection == UP_RIGHT || aiDirection == UP || aiDirection == UP_LEFT))
    aiDirection = scrChoose(DOWN, DOWN_RIGHT, DOWN_LEFT);

if (y >= BOTTOM_BOUNDARY && (aiDirection == DOWN_RIGHT || aiDirection == DOWN || aiDirection == DOWN_LEFT))
    aiDirection = scrChoose(UP, UP_RIGHT, UP_LEFT);

if (aiDirection == RIGHT)
{
    holdRight = true;
}
else if (aiDirection == UP_RIGHT)
{
    holdUp = true;
    holdRight = true;
}
else if (aiDirection == UP)
{
    holdUp = true;
}
else if (aiDirection == UP_LEFT)
{
    holdUp = true;
    holdLeft = true;
}
else if (aiDirection == LEFT)
{
    holdLeft = true;
}
else if (aiDirection == DOWN_LEFT)
{
    holdDown = true;
    holdLeft = true;
}
else if (aiDirection == DOWN)
{
    holdDown = true;
}
else if (aiDirection == DOWN_RIGHT)
{
    holdDown = true;
    holdRight = true;
}

if (aiFire1Timer)
{
    aiFire1Timer--;
    
    if (aiFire1Timer > 0)
        fire1 = true;
    else
        fire1released = true;
}

if (aiFire2Timer)
{
    aiFire2Timer--;
    
    if (aiFire2Timer > 0)
        fire2 = true;
    else
        fire2released = true;
}
