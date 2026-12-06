scr42_AIConfig();
weaponRect = scr42_DefineRect(id, 242, -32, 360, 360);
weaponRect20 = scr42_DefineRect(id, 182, -32, 242, 96);
weaponRect40 = scr42_DefineRect(id, 122, -32, 182, 64);
weaponRect60 = scr42_DefineRect(id, 62, -32, 122, 32);
weaponAltRect = scr42_DefineRect(id, 16, -80, 80, -48);
weaponAltRect40 = scr42_DefineRect(id, 24, -128, 80, -48);
meleeRect = scr42_DefineRect(id, -70, -16, 70, 16);
platBelowRect = scr42_DefineRect(id, -4, 12, 4, 16);
deflectOdds = [1.5, 3, 6];
dodgeOdds = [1.2, 2.5, 5];
elevateCancelOdds = [1.2, 2.5, 5];
weaponOdds = [0.75, 1.5, 3];
weaponAltOdds = [0.75, 2.5, 5];
weaponRandOdds = [2, 1, 0.5];
meleeOdds = [1.8, 3.5, 6.5];
scr42_AIGatherData();
meleeAvail = false;

if (verify(opp))
{
    if (!inMelee && !specialMelee && !meleeRecovery && !coolDownTimer && !hurt && !opp.invincible && !opp.hurt && !holdingBomb)
        meleeAvail = true;
}

scr42_AIAimForGoal();

if (inElevator || (holdingBomb && fire1Timer <= 8))
{
    aiDirection = 0;
    faceDirection = faceOpponent;
}

if (holdingBomb && fire1Timer <= 4)
{
    aiDirection = 0;
    
    if (!upTimer)
        stopTimer = 32;
    else
        stopTimer = 64;
}

if (verify(opp))
{
    if (!hurt && !opp.invincible && !holdingBomb)
    {
        if ((scr42_CheckRect(weaponAltRect, opp) || scr42_CheckRect(weaponAltRect, o42_Ring)) && scrRandom(100) <= weaponAltOdds[d] && weaponAvail && !inBlock && elevatorSpeed >= 0)
        {
            scr42_PressButton(F1, 1);
            scr42_PressButton(UP, 8);
        }
        else if ((scr42_CheckRect(weaponAltRect40, opp) || scr42_CheckRect(weaponAltRect40, o42_Ring)) && scrRandom(100) <= weaponAltOdds[d] && weaponAvail && !inBlock && elevatorSpeed >= 0)
        {
            scr42_PressButton(F1, 40);
            scr42_PressButton(UP, 48);
        }
        else if (scr42_CheckRect(meleeRect, opp) && scrRandom(100) <= meleeOdds[d] && meleeAvail && opp.blockTime < blockTimeThreshold[d] && !inBlock)
        {
            aiDirection = faceOpponent;
            faceDirection = faceOpponent;
            scr42_PressButton(F1, 1);
            scr42_PressButton(DOWN, 1);
            scr42_PressButton(UP, false);
        }
        else if ((scr42_CheckRect(weaponRect, opp) || scr42_CheckRect(weaponRect, o42_Ring)) && scrRandom(100) <= weaponOdds[d] && weaponAvail && !inBlock)
        {
            scr42_PressButton(F1, 1);
            scr42_PressButton(UP, false);
            scr42_PressButton(DOWN, false);
        }
        else if ((scr42_CheckRect(weaponRect20, opp) || scr42_CheckRect(weaponRect20, o42_Ring)) && scrRandom(100) <= weaponOdds[d] && weaponAvail && !inBlock)
        {
            scr42_PressButton(F1, 20);
            scr42_PressButton(UP, false);
            scr42_PressButton(DOWN, false);
        }
        else if ((scr42_CheckRect(weaponRect40, opp) || scr42_CheckRect(weaponRect40, o42_Ring)) && scrRandom(100) <= weaponOdds[d] && weaponAvail && !inBlock)
        {
            scr42_PressButton(F1, 40);
            scr42_PressButton(UP, false);
            scr42_PressButton(DOWN, false);
        }
        else if ((scr42_CheckRect(weaponRect60, opp) || scr42_CheckRect(weaponRect60, o42_Ring)) && scrRandom(100) <= weaponOdds[d] && weaponAvail && !inBlock)
        {
            scr42_PressButton(F1, 60);
            scr42_PressButton(UP, false);
            scr42_PressButton(DOWN, false);
        }
        else if (scrRandom(100) <= weaponRandOdds[d] && weaponAvail && !inBlock && !ringAvail)
        {
            if ((aiDirection == LEFT && x > 192) || (aiDirection == RIGHT && x < 192))
            {
                scr42_PressButton(F1, 1);
                scr42_PressButton(UP, false);
                scr42_PressButton(DOWN, false);
            }
        }
        else if (opp.meleeRecovery && scrRandom(100) <= recoveryExploitOdds[d])
        {
            repeat (2)
            {
                if (scr42_CheckRect(meleeRect, opp) && meleeAvail)
                {
                    aiDirection = faceOpponent;
                    faceDirection = faceOpponent;
                    scr42_PressButton(F1, 1);
                    scr42_PressButton(DOWN, 1);
                    scr42_PressButton(UP, false);
                }
            }
        }
    }
}

if (!inBlock)
{
    if (vertDirection == AIM_UP)
    {
        if (scrRandom(100) <= (8 + (50 * ringAvail)) && !inElevator && abs(x - destX) <= 8 && !collision_rectangle(bbox_left - 32, bbox_top - 120, bbox_right + 32, bbox_top, o42_Bomb, 0, 1) && (upTimer == 0 || !holdingBomb))
        {
            scr42_PressButton(F2, 8 + (48 * ringAvail));
            scr42_PressButton(DOWN, false);
        }
        else if (scrRandom(100) <= 1 && inElevator)
        {
            scr42_PressButton(F2, 32);
            scr42_PressButton(DOWN, false);
        }
        else if (scrRandom(100) <= 6 && inElevator && collision_rectangle(bbox_left, bbox_top - 2, bbox_right, bbox_top, o42_Ceiling, 0, 1))
        {
            scr42_PressButton(F2, 32);
            scr42_PressButton(DOWN, false);
        }
        else if (scrRandom(100) <= 4 && inElevator && elevatorSpeed > 0)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, false);
        }
    }
    else if (vertDirection == AIM_DOWN)
    {
        if ((scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && scrRandom(100) <= 5 && onGround && abs(x - destX) <= 8)
        {
            scr42_PressButton(F2, 32);
            scr42_PressButton(DOWN, 1);
        }
        else if (scrRandom(100) <= 8 && inElevator)
        {
            scr42_PressButton(F2, 32);
            scr42_PressButton(DOWN, 1);
        }
    }
    else if (vertDirection == 0)
    {
        if (scrRandom(100) <= 2 && !inElevator && y > 64 && !collision_rectangle(bbox_left - 32, bbox_top - 120, bbox_right + 32, bbox_top, o42_Bomb, 0, 1) && (upTimer == 0 || !holdingBomb))
        {
            scr42_PressButton(F2, 8);
            scr42_PressButton(DOWN, false);
        }
        else if (scrRandom(100) <= 4 && inElevator && collision_rectangle(bbox_left, bbox_top - 2, bbox_right, bbox_top, o42_Ceiling, 0, 1))
        {
            scr42_PressButton(F2, 32);
            scr42_PressButton(DOWN, false);
        }
        
        if ((scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && scrRandom(100) <= 4 && onGround)
        {
            scr42_PressButton(F2, 32);
            scr42_PressButton(DOWN, 1);
        }
        else if (scrRandom(100) <= 1 && inElevator)
        {
            scr42_PressButton(F2, 32);
            scr42_PressButton(DOWN, scrChoose(true, false));
        }
    }
}

if (verify(opp))
    scr42_AIBlockLogic();

if (willHit && !hurt && !invincible && !inBlock)
{
    if (closestWeapon.fightID == fightID)
        reps = 3;
    else
        reps = 1;
    
    repeat (reps)
    {
        if (scrRandom(100) <= deflectOdds[d] && weaponAvail && !deflecting)
        {
            if (x < closestWeapon.x)
                aiDirection = RIGHT;
            else
                aiDirection = LEFT;
            
            scr42_PressButton(F1, 30);
            scr42_PressButton(UP, false);
            scr42_PressButton(DOWN, false);
        }
        else if (scrRandom(100) <= dodgeOdds[d] && meleeAvail)
        {
            if (x < closestWeapon.x)
                aiDirection = RIGHT;
            else
                aiDirection = LEFT;
            
            scr42_PressButton(F1, 1);
            scr42_PressButton(DOWN, 1);
        }
        else if (scrRandom(100) <= elevateCancelOdds[d] && inElevator && elevatorSpeed < 0)
        {
            scr42_PressButton(F2, 32);
            scr42_PressButton(DOWN, 1);
        }
    }
}

if (scrRandom(100) <= mineClearOdds[1] && scr42_CheckRect(mineRect, o42_LandMine) && onGround && meleeAvail && !invincible && holdingBomb)
{
    scr42_PressButton(F2, false);
    aiDirection = 0;
    stopTimer = 40;
}
else
{
    scr42_AIClearMines();
}

var mineThreat = instance_place(x + (deltaX * 8), y + (deltaY * 8) + (8 * elevatorSpeed), o42_LandMine);

if (verify(mineThreat) && (deltaY > 0 || inElevator) && !onGround && scrRandom(100) <= mineAvoidOdds[1])
{
    if (aiDirection == 0)
        aiDirection = faceDirection;
    
    scr42_PressButton(F2, 24);
    
    if (elevatorSpeed > 0)
        scr42_PressButton(DOWN, false);
    else if (elevatorSpeed < 0)
        scr42_PressButton(DOWN, true);
    
    if (x < mineThreat.x)
        aiDirection = LEFT;
    else
        aiDirection = RIGHT;
}

scr42_AIExecuteInputs();
