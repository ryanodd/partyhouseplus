if (!verify(o43_Game))
    exit;

SPECIAL_COST = o43_Game.SPECIAL_COST;
teammate = -4;
opponents = array_create(2, -4);
numOpponents = 0;

with (o43_Athlete)
{
    if (id != other.id)
    {
        if (team != other.team)
        {
            other.opponents[other.numOpponents] = id;
            other.numOpponents++;
        }
        else if (team == other.team)
        {
            other.teammate = id;
        }
    }
}

beanbagsAvail = array_create(0);
numBags = 0;

with (o43_Beanbag)
{
    if (other.team == 1 && x <= (other.RIGHT_BOUNDARY + 8))
    {
        other.beanbagsAvail[other.numBags] = id;
        other.numBags++;
    }
    
    if (other.team == 2 && x >= (other.LEFT_BOUNDARY - 8))
    {
        other.beanbagsAvail[other.numBags] = id;
        other.numBags++;
    }
}

bbThreat = -4;
var closestDistance = 3000;

with (o43__CourtObject)
{
    if (team != other.team && SCORE_OBJECT)
    {
        var dist = point_distance(x, y, other.x, other.y);
        
        if (dist < closestDistance)
        {
            closestDistance = dist;
            other.bbThreat = id;
        }
    }
}

gatorsAvail = array_create(0);
numGators = 0;

with (o43_Gatorade)
{
    if (other.team == 1 && x <= (other.RIGHT_BOUNDARY + 8) && (deltaX + deltaY) == 0)
    {
        other.gatorsAvail[other.numGators] = id;
        other.numGators++;
    }
    
    if (other.team == 2 && x >= (other.LEFT_BOUNDARY - 8) && (deltaX + deltaY) == 0)
    {
        other.gatorsAvail[other.numGators] = id;
        other.numGators++;
    }
}

tmQuadX = scrChoose(0, 1);
tmQuadY = scrChoose(0, 1);

if (verify(teammate))
{
    if (team == 1)
    {
        if (teammate.x <= 112)
            tmQuadX = 0;
        else
            tmQuadX = 1;
        
        if (teammate.y <= 128)
            tmQuadY = 0;
        else
            tmQuadY = 1;
    }
    
    if (team == 2)
    {
        if (teammate.x <= 272)
            tmQuadX = 0;
        else
            tmQuadX = 1;
        
        if (teammate.y <= 128)
            tmQuadY = 0;
        else
            tmQuadY = 1;
    }
}

if (!controller && !disableAI)
{
    if (o43_Game.playMode == DEMO)
    {
        humanTeam = false;
        event_user(0);
    }
    else if (o43_Game.playMode == VS && team == 1)
    {
        humanTeam = true;
        
        if (o43_Game.TM_AI <= 1)
        {
            event_user(1);
        }
        else
        {
            AILevel = 2;
            event_user(0);
        }
    }
    else if (o43_Game.playMode == VS && o43_Game.numPlayers == 2 && team == 2)
    {
        humanTeam = true;
        
        if (o43_Game.TM_AI <= 1)
        {
            event_user(1);
        }
        else
        {
            AILevel = 2;
            event_user(0);
        }
    }
    else
    {
        humanTeam = false;
        event_user(0);
    }
}

if (team == 1)
{
    LEFT_BOUNDARY = 37;
    RIGHT_BOUNDARY = 192;
    
    if (SPECIAL_TRAIT == TRAIT_CROSS_LINE)
        RIGHT_BOUNDARY = 269;
}

if (team == 2)
{
    LEFT_BOUNDARY = 192;
    RIGHT_BOUNDARY = 347;
    
    if (SPECIAL_TRAIT == TRAIT_CROSS_LINE)
        LEFT_BOUNDARY = 115;
}

event_inherited();
pickupAvail = false;

if (controller && !fire2 && !disableMovement && !scr43_HandsFull(id) && !jumping && !pickingUp)
{
    var _pickupHere = collision_rectangle(bbox_left - 4, bbox_top + 8, bbox_right + 4, bbox_bottom + 4, o43_Beanbag, 0, 0);
    
    if (!verify(_pickupHere))
        _pickupHere = collision_rectangle(bbox_left - 4, bbox_top + 8, bbox_right + 4, bbox_bottom + 4, o43_Gatorade, 0, 0);
    
    if (verify(_pickupHere))
        pickupAvail = true;
}

if (controller && verify(o43_Game) && o43_Game.altControls)
{
    scr43_AltControls();
    exit;
}

if (verify(teammate))
{
    if (controller && fire1pressed && !fire2 && !disableAI && !justSwitched && !throwing && o43_Game.playMode == VS && (!hasBeanbag || (hasBeanbag && scr43_HandsFull(teammate))))
    {
        scr43_Sfx(o43_Game.soundSwitchCharacter, 50, -1, -1);
        
        with (o43_Athlete)
        {
            if (team == other.team)
            {
                controller = other.controller;
                justSwitched = true;
                switchTimer = 0;
                deltaX = 0;
                deltaY = 0;
            }
        }
        
        controller = 0;
        switchTimer = 0;
        deltaX = 0;
        deltaY = 0;
        aiDirection = 0;
    }
    
    if (fire1pressed && !disableMovement && !justSwitched && !jumping && !throwing && !pickingUp && hasBeanbag && !scr43_HandsFull(teammate))
    {
        var passedBag;
        
        if (team == 1)
            passedBag = scrCreateBullet(o43_BeanbagPassed, x + 8, y + 12, -1, teammate.x, teammate.y + 8, 6);
        else
            passedBag = scrCreateBullet(o43_BeanbagPassed, x - 8, y + 12, -1, teammate.x, teammate.y + 8, 6);
        
        if (verify(passedBag))
        {
            passedBag.passer = id;
            passedBag.target = teammate;
        }
        
        if (controller && o43_Game.playMode == VS)
        {
            scr43_Sfx(o43_Game.soundSwitchCharacter, 50, -1, -1);
            teammate.controller = controller;
            teammate.switchTimer = 0;
            teammate.deltaX = 0;
            teammate.deltaY = 0;
            teammate.justSwitched = true;
            controller = 0;
            deltaX = 0;
            deltaY = 0;
        }
        
        throwing = false;
        throwTimer = 0;
        releasing = true;
        releaseTimer = 0;
        disableMovement = true;
        hasBeanbag--;
    }
}

if (fire2pressed && !fire1 && !disableMovement && !scr43_HandsFull(id) && !jumping && !pickingUp && !collision_rectangle(LEFT_BOUNDARY, 0, RIGHT_BOUNDARY, 216, o43_BeanbagPassed, 0, 1))
{
    var beanbagNearby = collision_rectangle(bbox_left - 4, bbox_top + 8, bbox_right + 4, bbox_bottom + 4, o43_Beanbag, 0, 0);
    
    if (verify(beanbagNearby))
    {
        scr43_Sfx(o43_Game.soundPickUp, 20, -1, -1);
        hasBeanbag += 1;
        pickingUp = true;
        disableMovement = true;
        pickupTimer = 0;
        timeWithBag = 0;
        var _afterImage = instance_create(beanbagNearby.x, beanbagNearby.y, o43_AfterPickupImage);
        
        with (_afterImage)
            sprite_index = s43_Beanbag;
        
        with (beanbagNearby)
            instance_destroy();
    }
}

if (fire2pressed && !fire1 && !disableMovement && !hasBeanbag && !jumping && !pickingUp && !collision_rectangle(LEFT_BOUNDARY, 0, RIGHT_BOUNDARY, 216, o43_BeanbagPassed, 0, 1))
{
    var gatoradeNearby = collision_rectangle(bbox_left - 4, bbox_top + 8, bbox_right + 4, bbox_bottom + 4, o43_Gatorade, 0, 0);
    
    if (verify(gatoradeNearby))
    {
        scr43_Sfx(o43_Game.soundEarnStar, 60, 40, 10);
        pickingUp = true;
        disableMovement = true;
        pickupTimer = 0;
        special = min(6, special + 1);
        tStar = 30;
        var _afterImage = instance_create(gatoradeNearby.x, gatoradeNearby.y, o43_AfterPickupImage);
        
        with (_afterImage)
            sprite_index = s43_Gatorade;
        
        with (gatoradeNearby)
            instance_destroy();
        
        if (SPECIAL_TRAIT == TRAIT_SHARE_DRINK)
        {
            with (teammate)
            {
                special = min(6, special + 1);
                tStar = 30;
            }
        }
    }
}

if (pickingUp)
{
    deltaX = 0;
    deltaY = 0;
    pickupTimer++;
    
    if (pickupTimer >= PICKUP_TIME)
    {
        pickingUp = false;
        disableMovement = false;
    }
}

if (hasBeanbag)
    timeWithBag++;

if (fire2pressed && !fire1 && !disableMovement && hasBeanbag && !jumping && !pickingUp && !throwing)
{
    throwing = true;
    disableMovement = true;
    throwTimer = 0;
}

if (throwing)
{
    deltaX = 0;
    deltaY = 0;
    throwTimer++;
    
    if (throwTimer < THROW_START_TIME && !fire2)
    {
        var myJumpSound = o43_Game.soundJumpNormal;
        
        if (other.JUMP_HEIGHT > 30)
            myJumpSound = o43_Game.soundJumpHigh;
        
        scr43_Sfx(myJumpSound, 30, -1, -1, false, false);
        throwing = false;
        throwTimer = 0;
        jumping = true;
        jumpTimer = 0;
        jumpPad = false;
        jumpForced = false;
        disableMovement = true;
        deltaX = 0;
        deltaY = 0;
        jumpDir = 0;
    }
    
    if (fire1)
    {
        throwing = false;
        throwTimer = 0;
        disableMovement = false;
    }
    
    if (throwTimer >= THROW_START_TIME && !fire2)
    {
        if (team == 1)
        {
            if (holdUp && holdRight)
                beanDir = UP_RIGHT - 0.5;
            else if (holdDown && holdRight)
                beanDir = DOWN_RIGHT + 0.5;
            else if (holdUp)
                beanDir = UP_RIGHT;
            else if (holdDown)
                beanDir = DOWN_RIGHT;
            else
                beanDir = RIGHT;
        }
        
        if (team == 2)
        {
            if (holdUp && holdLeft)
                beanDir = UP_LEFT + 0.5;
            else if (holdDown && holdLeft)
                beanDir = DOWN_LEFT - 0.5;
            else if (holdUp)
                beanDir = UP_LEFT;
            else if (holdDown)
                beanDir = DOWN_LEFT;
            else
                beanDir = LEFT;
        }
        
        if (throwTimer >= THROW_CHARGE_TIME_4 && special >= SPECIAL_COST)
        {
            special -= o43_Game.SPECIAL_COST;
            event_user(2);
        }
        else
        {
            var thrownBag;
            
            if (team == 1)
                thrownBag = instance_create(x + 8, y + 12, o43_BeanbagSliding);
            else
                thrownBag = instance_create(x - 8, y + 12, o43_BeanbagSliding);
            
            if (verify(thrownBag))
            {
                var soundTrig = false;
                thrownBag.thrower = id;
                thrownBag.team = team;
                
                if (SPECIAL_TRAIT == TRAIT_WAVY_SHOTS)
                {
                    scr43_Sfx(o43_Game.soundThrowWave, 42, 40, 40);
                    soundTrig = true;
                    thrownBag.wavy = true;
                    wb = instance_create(thrownBag.x, thrownBag.y, o43_WavyBag);
                    
                    if (verify(wb))
                        wb.myParent = thrownBag.id;
                }
                
                if (throwTimer >= THROW_CHARGE_TIME_4)
                    throwSpeed = THROW_STRENGTH_LEVEL_4;
                else if (throwTimer >= THROW_CHARGE_TIME_3)
                    throwSpeed = THROW_STRENGTH_LEVEL_3;
                else if (throwTimer >= THROW_CHARGE_TIME_2)
                    throwSpeed = THROW_STRENGTH_LEVEL_2;
                else if (throwTimer >= THROW_CHARGE_TIME_1)
                    throwSpeed = THROW_STRENGTH_LEVEL_1;
                
                scrJTopDown_Accelerate(thrownBag, beanDir, throwSpeed, 1, 0);
                
                if (SPECIAL_TRAIT == TRAIT_LOB_BAGS || SPECIAL_TRAIT == TRAIT_ROBOT)
                {
                    scr43_Sfx(o43_Game.soundThrowLob, 42, 40, 40);
                    soundTrig = true;
                    thrownBag.inAir = true;
                    thrownBag.deltaZ = 2;
                    thrownBag.zHeight = 8;
                }
                
                if (!soundTrig)
                {
                    if (throwSpeed == THROW_STRENGTH_LEVEL_4)
                        scr43_Sfx(o43_Game.soundThrowHard, 42, 40, 40);
                    else
                        scr43_Sfx(o43_Game.soundThrowSoft, 22, 20, 20);
                }
            }
        }
        
        throwing = false;
        throwTimer = 0;
        releasing = true;
        releaseTimer = 0;
        disableMovement = true;
        hasBeanbag--;
    }
}

if (releasing)
{
    releaseTimer++;
    deltaX = 0.3;
    
    if (releaseTimer >= 20)
    {
        disableMovement = false;
        releasing = false;
    }
}

if (fire2pressed && !fire1 && !disableMovement && !hasBeanbag && !jumping)
{
    var myJumpSound = o43_Game.soundJumpNormal;
    
    if (other.JUMP_HEIGHT > 30)
        myJumpSound = o43_Game.soundJumpHigh;
    
    scr43_Sfx(myJumpSound, 30, -1, -1, false, false);
    jumping = true;
    jumpTimer = 0;
    disableMovement = true;
    jumpDir = 0;
    jumpPad = false;
    jumpForced = false;
}

if (controller && o43_Game.playMode != COOP && o43_Game.TM_JUMP_SYNC)
{
    with (teammate)
    {
        if (other.fire2pressed && !other.fire1 && (!disableMovement || pushing || pickingUp || (jumpPad && jumpTimer >= (CROUCH_TIME + AIR_TIME))) && (!jumping || (jumpPad && jumpTimer >= (CROUCH_TIME + AIR_TIME))) && !hovering && !knockDownTimer && timeWithBag < (TM_THROW_TIMER * 3))
        {
            jumping = true;
            jumpTimer = 0;
            disableMovement = true;
            deltaX = 0;
            deltaY = 0;
            moveDirection = false;
            jumpDir = 0;
            jumpForced = true;
            throwing = false;
            throwTimer = 0;
            releasing = true;
            releaseTimer = 0;
            pushing = false;
            pushTimer = 0;
            pickingUp = false;
            pickupTimer = 0;
            jumpPad = false;
            var _threatDir = 0;
            
            if (verify(o43_SpecialGear) && o43_SpecialGear.moveDir == o43_SpecialGear.RIGHT && team == 1)
            {
                _threatDir = 1;
            }
            else if (verify(o43_SpecialGear) && o43_SpecialGear.moveDir == o43_SpecialGear.LEFT && team == 2)
            {
                _threatDir = -1;
            }
            else if (verify(o43_SpecialWave) && o43_SpecialWave.deltaX > 0 && team == 2)
            {
                _threatDir = 1;
            }
            else if (verify(o43_SpecialWave) && o43_SpecialWave.deltaX < 0 && team == 1)
            {
                _threatDir = -1;
            }
            else if (verify(bbThreat) && bbThreat.deltaX < 0 && bbThreat.x > x && bbThreat.x > other.x)
            {
                _threatDir = -1;
            }
            else if (verify(bbThreat) && bbThreat.deltaX > 0 && bbThreat.x < x && bbThreat.x < other.x)
            {
                _threatDir = 1;
            }
            else if (opponents[0].throwing && opponents[0].throwTimer >= THROW_START_TIME)
            {
                if (team == 1)
                    _threatDir = -1;
                else
                    _threatDir = 1;
            }
            else if (opponents[1].throwing && opponents[1].throwTimer >= THROW_START_TIME)
            {
                if (team == 1)
                    _threatDir = -1;
                else
                    _threatDir = 1;
            }
            
            if (other.jumping)
            {
                if (_threatDir == -1 && x < other.x)
                {
                    jumpPad = true;
                    JUMP_PAD_TIME = floor((other.x - x) / 4);
                }
                
                if (_threatDir == 1 && x > other.x)
                {
                    jumpPad = true;
                    JUMP_PAD_TIME = floor((x - other.x) / 4);
                }
            }
        }
    }
}

if (jumping && !hovering)
{
    jumpTimer++;
    
    if (jumpDelta >= 10 && fire2pressed && special >= SPECIAL_COST)
    {
        hovering = true;
        hoverTimer = 0;
    }
    else if (jumpTimer >= (CROUCH_TIME + AIR_TIME + (JUMP_PAD_TIME * jumpPad) + JUMP_COOL_DOWN_TIME))
    {
        jumping = false;
        jumpTimer = 0;
        disableMovement = false;
    }
    else if (jumpTimer >= (CROUCH_TIME + AIR_TIME + (JUMP_PAD_TIME * jumpPad)))
    {
        disableMovement = true;
        deltaX = 0;
        deltaY = 0;
    }
    else if (jumpTimer >= CROUCH_TIME)
    {
        disableMovement = true;
        
        if (!jumpDir)
        {
            if (holdUp && holdRight)
                jumpDir = UP_RIGHT;
            else if (holdUp && holdLeft)
                jumpDir = UP_LEFT;
            else if (holdLeft && holdDown)
                jumpDir = DOWN_LEFT;
            else if (holdDown && holdRight)
                jumpDir = DOWN_RIGHT;
            else if (holdUp)
                jumpDir = UP;
            else if (holdLeft)
                jumpDir = LEFT;
            else if (holdDown)
                jumpDir = DOWN;
            else if (holdRight)
                jumpDir = RIGHT;
        }
        
        if (jumpDir)
            scrJTopDown_Accelerate(id, jumpDir, MOVE_ACCELERATION, false, MOVE_MAX_SPEED);
    }
    else
    {
        disableMovement = true;
        deltaX = 0;
        deltaY = 0;
        specialFlickerFlag = true;
    }
}

if (hovering)
{
    deltaX = 0;
    deltaY = 0;
    event_user(3);
}

var bb = collision_rectangle(x - 5, y - 8, x + 5, y + 16, o43_BeanbagPassed, 0, 1);

if (verify(bb))
{
    if (bb.passer != id)
    {
        if (!pickingUp && !knockDownTimer && bb.target == id)
        {
            scr43_Sfx(o43_Game.soundPickUp, 20, -1, -1);
            
            if (!scr43_HandsFull(id))
                hasBeanbag++;
            
            with (bb)
                instance_destroy();
            
            vortexedBag = -4;
        }
        else if (bb.target == id)
        {
            bb.target = -4;
        }
    }
}

var wb = instance_place(x, y, o43_WavyBag);
bb = -4;

if (verify(wb))
{
    var wavyParent = wb.myParent;
    
    if (verify(wavyParent))
    {
        if (wavyParent.team != team)
            bb = wavyParent;
    }
}
else
{
    bb = instance_place(x, y, o43__CourtObject);
}

if (verify(bb))
{
    if (jumpDelta <= bb.zHeight)
    {
        var bbSpeed = point_distance(0, 0, bb.deltaX, bb.deltaY);
        
        if (bb.NO_SPEED_REQ)
            bbSpeed = 2;
        
        if (bb.thrower != id && bbSpeed > MINIMUM_HIT_SPEED && bb.SCORE_OBJECT && !hitTimer)
        {
            scr43_Sfx(o43_Game.soundScoringHit, 70, 70, 70);
            hitTimer = 30;
            bb.wavy = false;
            bb.inAir = false;
            bb.zHeight = 0;
            
            if (bb.drawHitFx)
                scrFX(s43_FxHit, 1/3, bb.x, bb.y);
            
            with (o43_Game)
            {
                if (state != STATE_MATCH_OVER)
                {
                    var oppTeam;
                    
                    if (other.team == 1)
                        oppTeam = 2;
                    else
                        oppTeam = 1;
                    
                    pointScore[oppTeam] = min(pointScore[oppTeam] + 1, POINT_GOAL);
                    tScoreBlink[oppTeam] = 4;
                }
            }
            
            if (!bb.KNOCKDOWN_OBJECT)
                bb.deltaX *= -0.4;
            else if (bb.KNOCKDOWN_LOSE_SPEED)
                bb.deltaX *= 0.4;
        }
        
        if (bb.thrower != id && bbSpeed > MINIMUM_HIT_SPEED && bb.KNOCKDOWN_OBJECT && !knockDownTimer)
        {
            if (!bb.SCORE_OBJECT)
            {
                scr43_Sfx(o43_Game.soundSoftHit, 50, 50, 50);
                
                if (bb.drawHitFx)
                    scrFX(s43_FxHit, 1/3, bb.x, bb.y);
            }
            
            event_user(5);
        }
    }
}

bb = instance_place(x, y, o43_BeanbagPassed);

if (verify(bb))
{
    if (bb.isVortexed && bb.target != id && bb.passer != id && !hitTimer && !knockDownTimer && !hovering)
    {
        scr43_Sfx(o43_Game.soundScoringHit, 70, 70, 70);
        hitTimer = 30;
        scrFX(s43_FxHit, 1/3, bb.x, bb.y);
        var oppTeam;
        
        if (other.team == 1)
            oppTeam = 2;
        else
            oppTeam = 1;
        
        with (o43_Game)
        {
            if (state != STATE_MATCH_OVER)
            {
                pointScore[oppTeam] = min(pointScore[oppTeam] + 1, POINT_GOAL);
                tScoreBlink[oppTeam] = 4;
            }
        }
        
        event_user(5);
    }
}

var puddle = instance_place(x, y, o43_WaterPuddle);

if (!verify(puddle))
    puddle = instance_place(x, y, o43_BananaPeel);

if (!verify(puddle))
    slipped = false;

if (verify(puddle))
{
    if (!hitTimer && !knockDownTimer && !jumping && point_distance(0, 0, deltaX, deltaY) > 0 && !slipped)
    {
        slipped = true;
        puddle.puddleTimer = 100;
        
        if (SPECIAL_TRAIT != TRAIT_RUN_FASTER)
        {
            scr43_Sfx(o43_Game.soundSlip, 40, 40, 40);
            tSlipFx = 5;
            event_user(5);
        }
    }
}

var gear = instance_place(x, y, o43_SpecialGear);

if (verify(gear))
{
    if (gear.deltaX != 0 && !hitTimer && !knockDownTimer && !jumping)
    {
        scrFX(s43_FxHit, 1/3, gear.x, gear.y);
        
        if (gear.object_index == o43_Punisher)
        {
            scr43_Sfx(o43_Game.soundScoringHit, 110, 110, 110);
            hitTimer = 30;
            var oppTeam;
            
            if (other.team == 1)
                oppTeam = 2;
            else
                oppTeam = 1;
            
            with (o43_Game)
            {
                if (state != STATE_MATCH_OVER)
                {
                    pointScore[oppTeam] = min(pointScore[oppTeam] + 1, POINT_GOAL);
                    tScoreBlink[oppTeam] = 4;
                }
            }
        }
        
        event_user(5);
        knockDownTimer = round(KNOCKDOWN_TIME * 1.5);
    }
}

if (SPECIAL_TRAIT == TRAIT_PUSH || SPECIAL_TRAIT == TRAIT_ROBOT)
{
    var opp = -4;
    
    for (var i = 0; i < numOpponents; i++)
    {
        if (!verify(opp) && is_array(opponents))
            opp = instance_place(x, y, opponents[i]);
    }
    
    if (point_distance(0, 0, deltaX, deltaY) > 0 && !knockDownTimer && !hovering)
    {
        with (opp)
        {
            if (!hitTimer && !knockDownTimer && !jumping && !pushed)
            {
                scr43_Sfx(o43_Game.soundPush, 45, 45, 45);
                tSlipFx = 5;
                other.pushing = true;
                other.pushTimer = 0;
                knockDownTimer = round(KNOCKDOWN_TIME * 1.5);
                throwing = false;
                pickingUp = false;
                releasing = false;
                jumping = false;
                jumpDelta = 0;
                pushed = true;
                
                if (hasBeanbag)
                {
                    hasBeanbag--;
                    justDroppedTimer = 15;
                    
                    if (team == 1)
                        droppedBag = instance_create(x + 16, y + 14, o43_Beanbag);
                    
                    if (team == 2)
                        droppedBag = instance_create(x - 16, y + 14, o43_Beanbag);
                }
            }
        }
    }
}

if (pushing)
{
    pushTimer++;
    deltaX = 0.3;
    
    if (pushTimer >= 15)
        pushing = false;
}

bb = instance_place(x, y, o43__CourtObject);
var _paddedAirTime = AIR_TIME + (JUMP_PAD_TIME * jumpPad);

if (verify(bb) && !hitTimer && jumpDelta >= 1 && (jumpTimer < (CROUCH_TIME + (_paddedAirTime / 2)) || jumpDelta >= 5))
{
    var bbSpeed = point_distance(0, 0, bb.deltaX, bb.deltaY);
    
    if (bb.thrower != id && bbSpeed > 1 && bb.SCORE_OBJECT && tStar == 0)
    {
        scr43_Sfx(o43_Game.soundEarnStar, 60, 40, 10);
        tStar = 30;
        special = min(6, special + 1);
        
        if (SPECIAL_TRAIT == TRAIT_SHARE_DRINK)
        {
            with (teammate)
            {
                special = min(6, special + 1);
                tStar = 30;
            }
        }
    }
}

if (hitTimer)
    hitTimer--;

if (tStar)
    tStar--;

if (tKnockDownFx)
    tKnockDownFx--;

if (tSlipFx)
    tSlipFx--;

switchTimer++;

if (special >= SPECIAL_COST)
{
    if (throwTimer)
    {
        if ((throwTimer % 8) == 0)
            specialFlickerFlag = !specialFlickerFlag;
    }
    else if (hovering)
    {
        if ((hoverTimer % 8) == 0)
            specialFlickerFlag = !specialFlickerFlag;
    }
    else if (jumping)
    {
        if ((jumpTimer % 8) == 0)
            specialFlickerFlag = !specialFlickerFlag;
    }
}

if (knockDownTimer)
{
    knockDownTimer--;
    disableMovement = true;
    
    if (!pushed || knockDownTimer <= (round(KNOCKDOWN_TIME * 1.5) - 15))
        deltaX = 0;
    else if (team == 2)
        deltaX = 1.2;
    else
        deltaX = -1.2;
    
    deltaY = 0;
    throwTimer = 0;
    
    if (animationTimer == 15 && !crying)
    {
        event_user(6);
        scr43_Sfx(o43_Game.soundTrip, 50, 50, 50);
        tKnockDownFx = 2;
        var fx = scrFX(s43_FxDust, 0.2, x - 20, y + 13);
        fx.image_xscale = -1;
        fx.flickerMode = true;
        fx.flickerOn = 2;
        fx = scrFX(s43_FxDust, 0.2, x + 20, y + 13);
        fx.flickerMode = true;
        fx.flickerOn = 2;
    }
    
    if (knockDownTimer == 0)
    {
        disableMovement = false;
        pushed = false;
    }
}

justSwitched = false;

if (fastPassTimer)
    fastPassTimer--;

if (justDroppedTimer)
    justDroppedTimer--;
