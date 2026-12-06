scr42_AIConfig();
weaponRect = scr42_DefineRect(id, 0, 0, 360, 360);
weaponAltRect = scr42_DefineRect(id, 0, 0, 360, -360);
meleeRect = scr42_DefineRect(id, -56, 0, 56, 56);
weaponOdds = [0.75, 1.5, 3];
weaponAltOdds = [0.75, 1.5, 3];
meleeOdds = [1.8, 3.5, 6.5];
platBelowRect = scr42_DefineRect(id, -4, 12, 4, 16);
platBelowOdds = [3, 3, 3];
thrustOdds = [3, 3, 3];
thrustLow = 24;
thrustHigh = 96;
dropOdds = [1, 1, 1];
deflectOdds = [1.2, 2.5, 5];
dodgeOdds = [1.2, 2.5, 5];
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
        if (scrRandom(100) <= thrustOdds[d] && !jetting)
        {
            scr42_PressButton(F2, scrIRandomRange(thrustLow, thrustHigh));
            scr42_PressButton(DOWN, false);
        }
    }
    
    if (vertDirection == AIM_DOWN || vertDirection == 0)
    {
        if ((scr42_CheckRect(platBelowRect, o42_Platform) || scr42_CheckRect(platBelowRect, o42_PlatformMoving)) && scrRandom(100) <= platBelowOdds[d] && onGround)
        {
            scr42_PressButton(F2, 1);
            scr42_PressButton(DOWN, 1);
        }
        else if ((vertDirection == AIM_DOWN && scrRandom(100) <= (3 * dropOdds[d])) || ((vertDirection == 0 && scrRandom(100) <= dropOdds[d]) && !avoidingMine))
        {
            if (vertDirection == 0 && jetting)
                scr42_PressButton(F2, false);
            else if (vertDirection == AIM_DOWN)
                scr42_PressButton(F2, false);
        }
    }
}

if (verify(opp))
    scr42_AIBlockLogic();

if (willHit && !hurt && !invincible && !inBlock)
{
    if (closestWeapon.y < y)
        scr42_AIEvasionLogic(true);
    else
        scr42_AIEvasionLogic(false);
}

scr42_AIClearMines();

if (avoidingMine)
    avoidingMine--;

var mineThreat = instance_place(x + (deltaX * 12), y + (deltaY * 12), o42_LandMine);

if (verify(mineThreat) && deltaY > 0 && !onGround && scrRandom(100) <= mineAvoidOdds[1] && !jetting)
{
    if (aiDirection == 0)
        aiDirection = faceDirection;
    
    scr42_PressButton(F2, 160);
    avoidingMine = 160;
}

scr42_AIExecuteInputs();
