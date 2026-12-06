scr42_AIConfig();
weaponRect = scr42_DefineRect(id, 0, -48, 128, 128);
weaponAltRect = scr42_DefineRect(id, 0, -96, -48, 56);
meleeRect = scr42_DefineRect(id, -48, -16, 48, 16);
platAboveRect = scr42_DefineRect(id, -8, -50, 8, -16);
platAheadRect = scr42_DefineRect(id, 32, -50, 80, -16);
platBelowRect = scr42_DefineRect(id, -4, 12, 4, 16);
platEdgeRect = scr42_DefineRect(id, -4, 8, 0, 16);
platAboveOdds = [3, 3, 3];
platAheadOdds = [6, 6, 6];
platBelowOdds = [1.5, 1.5, 1.5];
platEdgeOdds = [25, 25, 25];
startHoverOdds = [2, 2, 2];
stopHoverOdds = [1.5, 1.5, 1.5];
deflectOdds = [1.2, 2.5, 5];
dodgeOdds = [1.5, 3, 6];
jumpOdds = [1.2, 2.5, 5];
meleeOdds = [1.8, 3.5, 6.5];
scr42_AIGatherData();
meleeAvail = false;

if (verify(opp))
{
    if (!inMelee && !specialMelee && !meleeRecovery && !coolDownTimer && !hurt && !opp.invincible && !opp.hurt)
        meleeAvail = true;
}

scr42_AIAimForGoal();

if (verify(opp))
    scr42_AIAttackLogic();

if (!inBlock)
{
    if (vertDirection == AIM_UP || vertDirection == 0)
    {
        if ((scr42_CheckRect(platAboveRect, o42_Platform) || scr42_CheckRect(platAboveRect, o42_PlatformMoving)) && scrRandom(100) <= platAboveOdds[d] && onGround && !hovering)
        {
            scr42_PressButton(F2, 24);
            aiDirection = 0;
            stopTimer = 32;
            scr42_PressButton(DOWN, false);
        }
        else if ((scr42_CheckRect(platAheadRect, o42_Platform) || scr42_CheckRect(platAheadRect, o42_PlatformMoving)) && scrRandom(100) <= platAheadOdds[d] && onGround && !hovering)
        {
            scr42_PressButton(F2, 24);
            aiDirection = faceDirection;
            scr42_PressButton(DOWN, false);
        }
        else if (vertDirection == AIM_UP && scrRandom(100) <= 5 && onGround && !hovering && abs(y - destY) <= 64)
        {
            scr42_PressButton(F2, 24);
            aiDirection = 0;
            scr42_PressButton(DOWN, false);
        }
        else if (!scr42_CheckRect(platEdgeRect, oJPlat____Floor) && scrRandom(100) <= platEdgeOdds[d] && onGround && !hovering)
        {
            scr42_PressButton(F2, 24);
            aiDirection = faceDirection;
        }
        else if (scrRandom(100) <= stopHoverOdds[d] && hovering)
        {
            scr42_PressButton(F2, 1);
        }
    }
    
    if (vertDirection == AIM_DOWN || vertDirection == 0)
    {
        if ((scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && scrRandom(100) <= (platBelowOdds[d] + (50 * ringAvail)) && onGround)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, true);
        }
        else if (scrRandom(100) <= (stopHoverOdds[d] + (50 * ringAvail)) && hovering)
        {
            scr42_PressButton(F2, 1);
        }
    }
    
    if (scrRandom(100) <= startHoverOdds[d] && vertDirection == 0 && abs(deltaY) < 2 && !onGround && !hovering)
        scr42_PressButton(F2, 1);
    
    if (scrRandom(100) <= (startHoverOdds[d] * 3) && !hovering && !onGround && destX != -1 && abs(destY - y) <= 32 && abs(destX - x) >= 64)
        scr42_PressButton(F2, 1);
}

if (verify(opp))
    scr42_AIBlockLogic();

if (willHit && !hurt && !invincible && !inBlock)
{
    if (scrRandom(100) <= jumpOdds[d] && onGround)
    {
        scr42_PressButton(F2, 24);
        aiDirection = 0;
        scr42_PressButton(DOWN, false);
    }
    else
    {
        scr42_AIEvasionLogic(false);
    }
}

scr42_AIClearMines();
var mineThreat = instance_place(x + (deltaX * 8), y + (deltaY * 8), o42_LandMine);

if (verify(mineThreat) && deltaY > 0 && !onGround && scrRandom(100) <= mineAvoidOdds[1] && !hovering)
{
    if (aiDirection == 0)
        aiDirection = faceDirection;
    
    scr42_PressButton(F2, 1);
}

scr42_AIExecuteInputs();
