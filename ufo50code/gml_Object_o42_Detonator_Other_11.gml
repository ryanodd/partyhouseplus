scr42_AIConfig();
weaponRect = scr42_DefineRect(id, 0, -32, 72, 32);
weaponAltRect = scr42_DefineRect(id, -32, -64, 32, 0);
weaponDownRect = scr42_DefineRect(id, -32, 0, 32, 64);
meleeRect = scr42_DefineRect(id, 0, 0, 72, 40);
meleeMineRect = scr42_DefineRect(id, 0, -56, 80, -40);
platAboveRect = scr42_DefineRect(id, -8, -40, 8, -16);
platAheadRect = scr42_DefineRect(id, 32, -40, 64, -16);
platBelowRect = scr42_DefineRect(id, -4, 12, 4, 16);
platEdgeRect = scr42_DefineRect(id, -4, 8, 0, 16);
weaponOdds = [1.8, 3.5, 7];
weaponAltOdds = [1.8, 3.5, 7];
weaponRandOdds = [1, 0.5, -1];
mineDropOdds = [4, 5, 5];
mineJumpOdds = [3, 3, 3];
mineMeleeOdds = [3, 3, 3];
platBelowOdds = [1.5, 1.5, 1.5];
stopAmount = 28;
cancelJumpOdds = [30, 30, 30];
deflectOdds = [1.5, 3, 6];
dodgeOdds = [1.5, 3, 6];
scr42_AIGatherData();
meleeAvail = false;

if (verify(opp))
{
    if (onGround && !inMelee && !specialMelee && !meleeRecovery && !coolDownTimer && !hurt && !opp.invincible && !opp.hurt)
        meleeAvail = true;
}

if (!mineTimer && onGround && !inBlock)
    mineAvail = true;
else
    mineAvail = false;

scr42_AIAimForGoal();

if (verify(opp))
{
    scr42_AIAttackLogic();
    var executeManeuver = false;
    var mineInRange = scr42_CheckRect(meleeRect, o42_LandMine);
    
    with (mineInRange)
    {
        if (scr42_CheckRect(other.meleeMineRect, other.opp) && other.meleeAvail && other.onGround)
            executeManeuver = true;
    }
    
    if (executeManeuver)
    {
        scr42_PressButton(F1, 1);
        scr42_PressButton(DOWN, 1);
    }
}

if (!inBlock && !hurt)
{
    if (vertDirection == AIM_UP)
    {
        if (scrRandom(100) <= mineJumpOdds[d] && mineAvail)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, false);
        }
        else if (scrRandom(100) <= mineJumpOdds[d] && mineAvail)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, false);
            aiDirection = 0;
            stopTimer = stopAmount;
        }
        else if (scrRandom(100) <= mineJumpOdds[d] && mineAvail)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, false);
            aiDirection = 0;
            stopTimer = stopAmount;
        }
    }
    else if (vertDirection == 0)
    {
        if (scrRandom(100) <= mineJumpOdds[d] && mineAvail)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, false);
            aiDirection = faceDirection;
        }
        else if (scrRandom(100) <= mineJumpOdds[d] && mineAvail)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, false);
            aiDirection = 0;
            stopTimer = stopAmount;
        }
        else if (scrRandom(100) <= platBelowOdds[d] && (scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && onGround)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, true);
        }
    }
    else if (vertDirection == AIM_DOWN)
    {
        repeat (3)
        {
            if (scrRandom(100) <= cancelJumpOdds[d] && !onGround && weaponAvail && deltaY < -2 && abs(destY - y) >= 80)
            {
                scr42_PressButton(F1, 1);
                scr42_PressButton(UP, false);
            }
            else if (scrRandom(100) <= (platBelowOdds[d] + (50 * ringAvail)) && (scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && onGround)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(DOWN, true);
            }
            else if (scrRandom(100) <= mineMeleeOdds[d] && scr42_CheckRect(mineRect, o42_LandMine) && meleeAvail && !stopTimer)
            {
                scr42_PressButton(F1, 1);
                scr42_PressButton(DOWN, true);
            }
            else if (scrRandom(100) <= mineJumpOdds[d] && mineAvail && !ringAvail)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(DOWN, false);
                aiDirection = faceDirection;
            }
        }
    }
}

if (verify(opp))
    scr42_AIBlockLogic();

if (willHit && !hurt && !invincible && !inBlock)
    scr42_AIEvasionLogic(false);

scr42_AIExecuteInputs();
