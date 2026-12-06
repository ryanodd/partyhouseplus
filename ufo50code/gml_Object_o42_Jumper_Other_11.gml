scr42_AIConfig();
weaponRect = scr42_DefineRect(id, 0, -16, 360, 16);
weaponAltRect = scr42_DefineRect(id, 0, -16, 96, 16);
meleeRect = scr42_DefineRect(id, -48, 0, 48, 40);
platAboveRect = scr42_DefineRect(id, -8, -40, 8, -16);
platAheadRect = scr42_DefineRect(id, 32, -40, 64, -16);
platBelowRect = scr42_DefineRect(id, -4, 12, 4, 16);
platEdgeRect = scr42_DefineRect(id, -4, 8, 0, 16);
platAboveOdds = [3, 3, 3];
platAheadOdds = [6, 6, 6];
platBelowOdds = [1.5, 1.5, 1.5];
platEdgeOdds = [25, 25, 25];
deflectOdds = [0.75, 1.5, 3];
dodgeOdds = [1.5, 3, 6];
spinOdds = [0.75, 1.5, 3];
jumpOdds = [0.75, 1.5, 3];
scr42_AIGatherData();
meleeAvail = false;

if (verify(opp))
{
    if (onGround && !inMelee && !specialMelee && !meleeRecovery && !coolDownTimer && !hurt && !opp.invincible && !opp.hurt)
        meleeAvail = true;
}

scr42_AIAimForGoal();

if (verify(opp))
    scr42_AIAttackLogic();

if (!inBlock)
{
    if (vertDirection == AIM_UP || vertDirection == 0)
    {
        if ((scr42_CheckRect(platAboveRect, o42_Platform) || scr42_CheckRect(platAboveRect, o42_PlatformMoving)) && scrRandom(100) <= platAboveOdds[d] && onGround)
        {
            scr42_PressButton(F2, 24);
            aiDirection = 0;
            stopTimer = 24;
            scr42_PressButton(DOWN, false);
        }
        else if ((scr42_CheckRect(platAboveRect, o42_Platform) || scr42_CheckRect(platAboveRect, o42_PlatformMoving)) && scrRandom(100) <= (platAboveOdds[d] * 4) && !alreadyDoubleJumped && deltaY >= -1)
        {
            scr42_PressButton(F2, 24);
            aiDirection = 0;
            stopTimer = 24;
            scr42_PressButton(DOWN, false);
        }
        else if ((scr42_CheckRect(platAheadRect, o42_Platform) || scr42_CheckRect(platAheadRect, o42_PlatformMoving)) && scrRandom(100) <= platAheadOdds[d] && onGround)
        {
            scr42_PressButton(F2, 24);
            aiDirection = faceDirection;
            scr42_PressButton(DOWN, false);
        }
        else if ((scr42_CheckRect(platAheadRect, o42_Platform) || scr42_CheckRect(platAheadRect, o42_PlatformMoving)) && scrRandom(100) <= (platAheadOdds[d] * 4) && !alreadyDoubleJumped && abs(deltaY) < 1)
        {
            scr42_PressButton(F2, 24);
            aiDirection = faceDirection;
            scr42_PressButton(DOWN, false);
        }
        else if (vertDirection == AIM_UP && scrRandom(100) <= 4 && (onGround || (!alreadyDoubleJumped && abs(deltaY) < 1)))
        {
            scr42_PressButton(F2, 24);
            aiDirection = 0;
            scr42_PressButton(DOWN, false);
        }
        else if (!scr42_CheckRect(platEdgeRect, oJPlat____Floor) && scrRandom(100) <= platEdgeOdds[d] && onGround)
        {
            scr42_PressButton(F2, 24);
            aiDirection = faceDirection;
        }
    }
    
    if (vertDirection == AIM_DOWN || vertDirection == 0)
    {
        if ((scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && scrRandom(100) <= platBelowOdds[d] && onGround)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, 1);
        }
    }
}

if (verify(opp))
    scr42_AIBlockLogic();

if (willHit && !hurt && !invincible && !inBlock)
{
    if (closestWeapon.fightID == fightID)
        multiplier = 4;
    else
        multiplier = 1;
    
    if (closestWeapon.fightID == fightID && scrRandom(100) <= (spinOdds[d] * multiplier) && ((!onGround && !alreadyDoubleJumped) || (onGround && scr42_CheckRect(platBelowRect, o42_Platform))))
    {
        scr42_PressButton(F2, 24);
        
        if (onGround)
            scr42_PressButton(DOWN, 1);
        
        aiDirection = 0;
    }
    else if (scrRandom(100) <= (jumpOdds[d] * multiplier) && onGround)
    {
        scr42_PressButton(F2, 24);
        aiDirection = 0;
        scr42_PressButton(DOWN, false);
    }
    else
    {
        repeat (multiplier)
            scr42_AIEvasionLogic(true);
    }
}

scr42_AIClearMines();
var mineThreat = instance_place(x + (deltaX * 10), y + (deltaY * 10), o42_LandMine);

if (verify(mineThreat) && deltaY > 0 && !onGround && scrRandom(100) <= mineAvoidOdds[1])
{
    if (aiDirection == 0)
        aiDirection = faceDirection;
    
    if (!alreadyDoubleJumped)
        scr42_PressButton(F2, 16);
    else if (x < mineThreat.x)
        aiDirection = LEFT;
    else
        aiDirection = RIGHT;
}

scr42_AIExecuteInputs();
