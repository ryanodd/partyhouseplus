if (!verify(teammate))
    exit;

scrInputClear();
aiTimer += scrIRandomRange(1, 3);
var beanbagNearby = collision_rectangle(bbox_left - 4, bbox_top + 8, bbox_right + 4, bbox_bottom + 4, o43_Beanbag, 0, 0);

if (verify(beanbagNearby) && !scr43_HandsFull(id) && (!jumping || jumpTimer >= (CROUCH_TIME + AIR_TIME + (jumpPad * JUMP_PAD_TIME))) && o43_Game.TM_AI >= 1 && switchTimer >= 30)
{
    aiFire2Timer = 30;
    fire2pressed = true;
    fire2 = true;
    deltaX = 0;
    deltaY = 0;
    aiDirection = false;
}

if (jumping && jumpForced)
{
    aiDirection = false;
    deltaX = 0;
    deltaY = 0;
}

if ((aiTimer % 17) == 0 && !jumping && !throwing && switchTimer >= 30)
{
    var target = -4;
    var targetQuadX = !tmQuadX;
    var targetQuadY = !tmQuadY;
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
    
    if (numBags > 0 && !scr43_HandsFull(id) && o43_Game.TM_AI >= 1)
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
        
        if (!scr43_HandsFull(teammate))
        {
            var distToBag = point_distance(x, y, beanbagsAvail[closestBagIndex].x, beanbagsAvail[closestBagIndex].y - 12);
            var tmDistToBag = point_distance(teammate.x, teammate.y, beanbagsAvail[closestBagIndex].x, beanbagsAvail[closestBagIndex].y - 12);
            
            if (distToBag > tmDistToBag)
                target = -4;
        }
        
        if (verify(target))
        {
            if (team == 1)
            {
                if (collision_rectangle(teammate.x, teammate.y - 16, teammate.x + 80, teammate.y + 16, target, false, true))
                    target = -4;
            }
            
            if (team == 2)
            {
                if (collision_rectangle(teammate.x - 80, teammate.y - 16, teammate.x, teammate.y + 16, target, false, true))
                    target = -4;
            }
        }
        
        if (verify(target))
        {
            targetX = target.x;
            targetY = target.y - 12;
        }
    }
    
    aiDirection = scrJTopDown_AimAt(id, targetX, targetY, 0);
    
    if (!verify(target) && abs(x - targetX) <= 12 && abs(y - targetY) <= 12)
        aiDirection = false;
    
    var _activeThreat = false;
    
    with (o43_SpecialBomb)
    {
        if (other.team == 1 && x <= other.RIGHT_BOUNDARY)
            _activeThreat = true;
        
        if (other.team == 2 && x >= other.LEFT_BOUNDARY)
            _activeThreat = true;
    }
    
    with (o43_SpecialBanana)
    {
        if (other.team == 1 && x <= other.RIGHT_BOUNDARY)
            _activeThreat = true;
        
        if (other.team == 2 && x >= other.LEFT_BOUNDARY)
            _activeThreat = true;
    }
    
    with (o43_SpecialExplosion)
    {
        if (other.team == 1 && x <= other.RIGHT_BOUNDARY)
            _activeThreat = true;
        
        if (other.team == 2 && x >= other.LEFT_BOUNDARY)
            _activeThreat = true;
    }
    
    with (o43_SpecialBoomerang)
    {
        if (other.team == 1 && x <= other.RIGHT_BOUNDARY)
            _activeThreat = true;
        
        if (other.team == 2 && x >= other.LEFT_BOUNDARY)
            _activeThreat = true;
    }
    
    if (_activeThreat)
        aiDirection = false;
}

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
