scr42_AIConfig();
weaponRect = scr42_DefineRect(id, 88, -24, 360, 48);
weaponAltRect = scr42_DefineRect(id, 0, -24, 88, 8);
meleeRect = scr42_DefineRect(id, -48, -32, 48, 0);
platBelowRect = scr42_DefineRect(id, -4, 12, 4, 16);
weaponOdds = [1.2, 2.5, 5];
weaponAltOdds = [1.2, 2.5, 5];
weaponRandOdds = [3, 1.5, 0.7];
dropDownOdds = [2, 2, 2];
flipOdds = [2, 2, 2];
stopOdds = [1, 1, 1];
stopAmount = 48;
deflectOdds = [1, 2, 4];
dodgeOdds = [1, 2, 4];
flipEscapeOdds = [1.8, 3.5, 7];
scr42_AIGatherData();
meleeAvail = false;

if (verify(opp))
{
    if (onGround && !inMelee && !specialMelee && !meleeRecovery && !coolDownTimer && !hurt && !opp.invincible && !opp.hurt)
        meleeAvail = true;
}

scr42_AIAimForGoal();

if (verify(opp))
{
    if (!hurt && !opp.invincible)
    {
        if (scr42_CheckRect(weaponAltRect, opp) && scrRandom(100) <= weaponAltOdds[d] && weaponAvail && !inBlock)
        {
            scr42_PressButton(F1, 1);
            scr42_PressButton(UP, 1);
        }
        else if (scr42_CheckRect(meleeRect, opp) && scrRandom(100) <= meleeOdds[d] && meleeAvail && opp.blockTime < blockTimeThreshold[d] && !inBlock)
        {
            aiDirection = faceOpponent;
            faceDirection = faceOpponent;
            scr42_PressButton(F1, 1);
            scr42_PressButton(DOWN, 1);
            scr42_PressButton(UP, false);
        }
        else if (scr42_CheckRect(weaponRect, opp) && scrRandom(100) <= weaponOdds[d] && weaponAvail && !inBlock)
        {
            if (d == HARD && point_distance(x, y, opp.x, opp.y) <= 80)
                scr42_PressButton(UP, true);
            else
                scr42_PressButton(UP, false);
            
            scr42_PressButton(F1, 1);
            scr42_PressButton(DOWN, false);
            stopTimer = stopAmount;
            aiDirection = 0;
        }
        else if (scrRandom(100) <= weaponRandOdds[d] && weaponAvail && !inBlock && !ringAvail)
        {
            if ((aiDirection == LEFT && x > 192) || (aiDirection == RIGHT && x < 192))
            {
                scr42_PressButton(F1, 1);
                scr42_PressButton(UP, false);
                scr42_PressButton(DOWN, false);
            }
            
            stopTimer = stopAmount;
            aiDirection = 0;
        }
        else if (opp.meleeRecovery && scrRandom(100) <= recoveryExploitOdds[d])
        {
            if (scr42_CheckRect(meleeRect, opp) && meleeAvail)
            {
                aiDirection = faceOpponent;
                faceDirection = faceOpponent;
                scr42_PressButton(F1, 1);
                scr42_PressButton(DOWN, 1);
                scr42_PressButton(UP, false);
            }
            else if (scr42_CheckRect(weaponRect, opp) && weaponAvail)
            {
                scr42_PressButton(F1, 1);
                scr42_PressButton(DOWN, false);
                scr42_PressButton(UP, true);
            }
        }
    }
}

if (!inBlock)
{
    if (vertDirection == AIM_UP)
    {
        repeat (2)
        {
            if (scrRandom(100) <= flipOdds[d] && GRAVITY > 0)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(DOWN, false);
            }
            
            if (scrRandom(100) <= (dropDownOdds[d] + (ringAvail * 20)) && (scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && GRAVITY < 0 && onGround)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(DOWN, true);
            }
        }
    }
    else if (vertDirection == AIM_DOWN)
    {
        repeat (2)
        {
            if (scrRandom(100) <= flipOdds[d] && GRAVITY < 0)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(DOWN, false);
            }
            
            if (scrRandom(100) <= (dropDownOdds[d] + (ringAvail * 20)) && (scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && GRAVITY > 0 && onGround)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(DOWN, true);
            }
        }
    }
    else
    {
        if ((scrRandom(100) <= flipOdds[d] && weaponAvail) || (scrRandom(100) < (-flipOdds[d] / 2) && !weaponAvail))
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, false);
        }
        
        if (scrRandom(100) <= dropDownOdds[d] && (scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && onGround)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, true);
        }
    }
}

if (verify(opp))
    scr42_AIBlockLogic();

if (willHit && !hurt && !invincible && !inBlock)
{
    if (scrRandom(100) <= flipEscapeOdds[d])
    {
        scr42_PressButton(F2, 24);
        scr42_PressButton(DOWN, false);
    }
    else
    {
        scr42_AIEvasionLogic(true);
    }
}

scr42_AIClearMines();
var mineThreat = instance_place(x + (deltaX * 8), y + (deltaY * 8), o42_LandMine);

if (!verify(mineThreat))
    mineThreat = instance_place(x + (deltaX * 4), y + (deltaY * 4), o42_LandMine);

if (verify(mineThreat) && deltaY > 0 && !onGround && scrRandom(100) <= mineAvoidOdds[1])
{
    scr42_PressButton(F2, 12);
    
    if (aiDirection == 0)
        aiDirection = faceDirection;
}

scr42_AIExecuteInputs();
