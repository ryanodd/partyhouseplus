scr42_AIConfig();
weaponRect = scr42_DefineRect(id, 0, -360, 360, 360);
weaponAltRect = scr42_DefineRect(id, 0, -16, 360, 16);
meleeRect = scr42_DefineRect(id, -20, -64, 20, 0);
meleeJumpingRect = scr42_DefineRect(id, -80, -360, 80, -64);
platAboveRect = scr42_DefineRect(id, -4, -132, 4, -32);
platBelowRect = scr42_DefineRect(id, -4, 12, 4, 16);
platEdgeRect = scr42_DefineRect(id, -4, 8, 0, 16);
weaponOdds = [5, 5, 5];
weaponAltOdds = [1, 2, 4];
weaponFireOdds = [8, 16, 32];
weaponWaitOdds = [1.5, 1.5, 1.5];
weaponCancelOdds = [1.5, 1.5, 1.5];
meleeOdds = [2, 4, 8];
meleeJumpingOdds = [15, 30, 60];
jumpUpOdds = [3, 3, 3];
jumpForwardOdds = [3, 3, 3];
dropDownOdds = [1.5, 1.5, 1.5];
platEdgeOdds = [15, 15, 15];
deflectOdds = [1.2, 2.5, 4.5];
dodgeOdds = [1.2, 2.5, 5];
scr42_AIGatherData();

if (aiming)
    weaponAvail = false;

meleeAvail = false;

if (verify(opp))
{
    if ((onGround || (!onGround && deltaY <= 0)) && !inMelee && !specialMelee && !meleeRecovery && !coolDownTimer && !hurt && !opp.invincible && !opp.hurt)
        meleeAvail = true;
}

scr42_AIAimForGoal();

if (verify(opp))
{
    var aimQuality = AIM_OFF;
    
    if (aiming)
    {
        var distToOpp = point_distance(x, y, opp.x, opp.y);
        var shotEndX = x + (distToOpp * dcos(aimerAngle));
        var shotEndY = y - (distToOpp * dsin(aimerAngle));
        
        if (collision_line(x, y, shotEndX, shotEndY, opp, 0, 1))
            aimQuality = AIM_GOOD;
        else if (shotEndY < opp.y)
            aimQuality = AIM_HIGH;
        else if (shotEndY > opp.y)
            aimQuality = AIM_LOW;
    }
    
    if (!hurt && !opp.invincible)
    {
        if (scrRandom(100) <= weaponFireOdds[d] && aiming && collision_line(x, y, x + (360 * dcos(aimerAngle)), y - (360 * dsin(aimerAngle)), opp, 0, 1))
        {
            scr42_PressButton(F1, false);
        }
        else if (scrRandom(100) <= weaponCancelOdds[d] && aiming && ((aimQuality == AIM_HIGH && opp.y <= y) || (aimQuality == AIM_LOW && opp.y > y)))
        {
            scr42_PressButton(F1, false);
        }
        else if (scrRandom(100) <= weaponWaitOdds[d] && aiming && ((aimQuality == AIM_HIGH && opp.y > y) || (aimQuality == AIM_LOW && opp.y <= y)))
        {
            fire1Timer += 24;
        }
        else if (scr42_CheckRect(weaponAltRect, opp) && scrRandom(100) <= weaponAltOdds[d] && weaponAvail && !inBlock && !specialMelee && !aiming)
        {
            scr42_PressButton(F1, 1);
            scr42_PressButton(UP, 1);
        }
        else if (scr42_CheckRect(meleeRect, opp) && scrRandom(100) <= meleeOdds[d] && meleeAvail && opp.blockTime < blockTimeThreshold[d] && !inBlock && !aiming)
        {
            aiDirection = faceOpponent;
            faceDirection = faceOpponent;
            scr42_PressButton(F1, 1);
            scr42_PressButton(DOWN, 1);
            scr42_PressButton(UP, false);
        }
        else if (scrRandom(100) <= meleeJumpingOdds[d] && scr42_CheckRect(meleeJumpingRect, opp) && charging && onGround && meleeAvail && !aiming && opp.blockTime < (blockTimeThreshold[d] * 2) && !inBlock)
        {
            scr42_PressButton(F2, CHARGE_MAX - chargeTimer - 1);
            scr42_PressButton(F1, false);
            
            if (abs(opp.x - x) <= 32)
            {
                scr42_PressButton(LEFT, false);
                scr42_PressButton(RIGHT, false);
            }
            else if (opp.x < x)
            {
                scr42_PressButton(LEFT, true);
                scr42_PressButton(RIGHT, false);
            }
            else if (opp.x > x)
            {
                scr42_PressButton(LEFT, false);
                scr42_PressButton(RIGHT, true);
            }
        }
        else if (scr42_CheckRect(weaponRect, opp) && scrRandom(100) <= weaponOdds[d] && weaponAvail && !inBlock && !opp.hurt && !specialMelee && aiDirection == faceOpponent)
        {
            scr42_PressButton(F1, 60);
            scr42_PressButton(DOWN, false);
        }
        else if (opp.meleeRecovery && scrRandom(100) <= recoveryExploitOdds[d])
        {
            if (scr42_CheckRect(meleeRect, opp) && meleeAvail && abs(x - opp.x) <= 14)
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
                scr42_PressButton(UP, false);
            }
        }
    }
}

if (!inBlock)
{
    if (vertDirection == AIM_UP)
    {
        if (abs(x - destX) < 88 && abs(y - destY) >= 16 && scrRandom(100) <= (jumpUpOdds[d] * 2) && (onGround || deltaY > 0) && !charging)
        {
            var targetHeight = y - destY;
            scr42_PressButton(F2, round((targetHeight + 15) / 3.2));
            scr42_PressButton(DOWN, false);
            aiDirection = 0;
            stopTimer = fire2Timer + 2;
        }
        else if (abs(x - destX) >= 88 && scrRandom(100) <= (jumpForwardOdds[d] * 2) && (onGround || deltaY > 0) && !charging)
        {
            scr42_PressButton(F2, round((destY + 15) / 3.2));
            
            if (x < destX)
                aiDirection = RIGHT;
            else
                aiDirection = LEFT;
            
            faceDirection = aiDirection;
        }
    }
    else if (vertDirection == AIM_DOWN)
    {
        if ((scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && scrRandom(100) <= ((dropDownOdds[d] * 3) + (50 * ringAvail)) && onGround && !charging)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, 1);
        }
        else if (scrRandom(100) <= 10 && charging)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, 13);
        }
    }
    else if (vertDirection == 0)
    {
        if ((scr42_CheckRect(platAboveRect, o42_Platform) || scr42_CheckRect(platAboveRect, o42_PlatformMoving)) && scrRandom(100) <= jumpUpOdds[d] && (onGround || deltaY > 0) && !charging)
        {
            var platAbove = scr42_CheckRect(platAboveRect, o42_Platform);
            
            if (!verify(platAbove))
                platAbove = scr42_CheckRect(platAboveRect, o42_PlatformMoving);
            
            var targetY = 32;
            
            if (verify(platAbove))
                targetY = platAbove.y - 12;
            
            var targetHeight = y - targetY;
            scr42_PressButton(F2, round((targetHeight + 15) / 3.2));
            scr42_PressButton(DOWN, false);
            aiDirection = 0;
            stopTimer = fire2Timer + 2;
        }
        else if (abs(x - destX) >= 64 && scrRandom(100) <= jumpForwardOdds[d] && (onGround || deltaY > 0) && !charging)
        {
            scr42_PressButton(F2, scrIRandomRange(24, 48));
            
            if (x < destX)
                aiDirection = RIGHT;
            else
                aiDirection = LEFT;
        }
        else if ((scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && scrRandom(100) <= dropDownOdds[d] && onGround)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, 1);
        }
    }
    
    if (!scr42_CheckRect(platEdgeRect, oJPlat____Floor) && scrRandom(100) <= platEdgeOdds[d] && onGround && !charging)
    {
        stopTimer = 32;
        aiDirection = 0;
    }
}

if (verify(opp))
    scr42_AIBlockLogic();

if (willHit && !hurt && !invincible && !inBlock)
{
    if (scrRandom(100) <= (dodgeOdds[d] * 2) && charging && chargeTimer >= (CHARGE_MAX - 3) && onGround && meleeAvail && !aiming)
    {
        scr42_PressButton(F1, 3);
        scr42_PressButton(DOWN, false);
    }
    else
    {
        scr42_AIEvasionLogic(false);
    }
}

scr42_AIClearMines();
var mineThreat = instance_place(x + (deltaX * 12), y + (deltaY * 12), o42_LandMine);

if (!verify(mineThreat))
    mineThreat = instance_place(x + (deltaX * 8), y + (deltaY * 8), o42_LandMine);

if (verify(mineThreat) && deltaY >= -1 && !onGround && scrRandom(100) <= mineAvoidOdds[1])
{
    scr42_PressButton(F1, 16);
    scr42_PressButton(DOWN, 16);
}

scr42_AIExecuteInputs();
