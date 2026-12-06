scr42_AIConfig();
weaponRect = scr42_DefineRect(id, 0, -8, 144, 32);
weaponAltRect = scr42_DefineRect(id, 0, -32, 104, 8);
meleeRect = scr42_DefineRect(id, -56, 0, 56, 16);
platAboveLine = scr42_DefineLine(id, 0 + gDeltaX, -32 + gDeltaY, 0 + gDeltaX, -136 + gDeltaY);

if (faceDirection == RIGHT)
{
    platAheadLine = scr42_DefineLine(id, 24 + gDeltaX, -24 + gDeltaY, 96 + gDeltaX, -96 + gDeltaY);
    platAheadCloseLine = scr42_DefineLine(id, 24 + gDeltaX, -24 + gDeltaY, 48 + gDeltaX, -48 + gDeltaY);
}
else
{
    platAheadLine = scr42_DefineLine(id, -24 + gDeltaX, -24 + gDeltaY, -96 + gDeltaX, -96 + gDeltaY);
    platAheadCloseLine = scr42_DefineLine(id, -24 + gDeltaX, -24 + gDeltaY, -48 + gDeltaX, -48 + gDeltaY);
}

platBelowRect = scr42_DefineRect(id, -4, 12, 4, 16);
platEdgeRect = scr42_DefineRect(id, -4, 8, 0, 16);
grapX = x + gDeltaX;
grapY = y + gDeltaY;

do
{
    grapX += faceDirection;
    grapY--;
}
until (instance_position(grapX, grapY, o42_Platform) || instance_position(grapX, grapY, o42_Ceiling) || instance_position(grapX, grapY, o42_Wall));

grapDist = point_distance(x, y, grapX, grapY);
weaponOdds = [1.8, 3.5, 7];
weaponAltOdds = [1, 2, 4.5];
weaponRandOdds = [3, 1.5, 0.8];
swingAttackOdds = [5, 15, 30];
platAboveOdds = [3, 3, 3];
platAheadOdds = [3, 3, 3];
platBelowOdds = [4, 4, 4];
letGoOdds = [2, 2, 2];
upwardLaunchOdds = [25, 25, 25];
forwardLaunchOdds = [25, 25, 25];
cancelDropOdds = [5, 5, 5];
deflectOdds = [1, 2, 4];
dodgeOdds = [1.5, 3, 6];
swingThroughOdds = [-1, -1, -1];
liftAwayOdds = [0.75, 1.5, 3];
ringGrabOdds = [2, 4, 9];
scr42_AIGatherData();
meleeAvail = false;

if (verify(opp))
{
    if ((onGround || grappleState == 3) && !inMelee && !specialMelee && !meleeRecovery && !coolDownTimer && !hurt && !opp.invincible && !opp.hurt)
        meleeAvail = true;
}

scr42_AIAimForGoal();

if (verify(opp))
{
    scr42_AIAttackLogic();
    
    if ((scr42_CheckLine(platAheadLine, o42_Platform) || scr42_CheckLine(platAheadLine, o42_Ceiling) || scr42_CheckLine(platAheadLine, o42_PlatformMoving)) && !scr42_CheckLine(platAheadLine, o42_Wall) && scrRandom(100) < swingAttackOdds[d] && !grappleState && !inBlock && !hurt && !opp.invincible && collision_circle(grapX, grapY, grapDist, opp, false, true) && !collision_circle(grapX, grapY, grapDist - 16, opp, false, true) && oppY > grapY && faceDirection == faceOpponent && !coolDownTimer)
    {
        scr42_PressButton(F2, 1);
        scr42_PressButton(UP, false);
        scr42_PressButton(DOWN, false);
    }
}

if (grappleState == 3)
    aiDirection = 0;

if (!inBlock)
{
    if (grappleState == 0)
    {
        if (vertDirection == AIM_UP || vertDirection == 0)
        {
            if ((scr42_CheckLine(platAboveLine, o42_Platform) || scr42_CheckLine(platAboveLine, o42_Ceiling) || scr42_CheckLine(platAboveLine, o42_PlatformMoving)) && !scr42_CheckLine(platAboveLine, o42_Wall) && scrRandom(100) <= platAboveOdds[d] && destX != -1 && abs(destX - x) <= 80)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(UP, 1);
                scr42_PressButton(DOWN, false);
                aiDirection = 0;
            }
            else if ((scr42_CheckLine(platAheadLine, o42_Platform) || scr42_CheckLine(platAheadLine, o42_Ceiling) || scr42_CheckLine(platAheadLine, o42_PlatformMoving)) && !scr42_CheckLine(platAheadLine, o42_Wall) && scrRandom(100) <= platAheadOdds[d] && (destX == -1 || abs((x - destX) > 48)))
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(DOWN, false);
                scr42_PressButton(UP, false);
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
        
        var ringAbove = scr42_CheckLine(platAboveLine, o42_Ring);
        var ringAhead = scr42_CheckLine(platAheadLine, o42_Ring);
        
        if (verify(ringAbove) && !grappleState && scrRandom(100) <= ringGrabOdds[d])
        {
            if (ringAbove.state == ringAbove.STATE_READY)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(UP, 1);
                scr42_PressButton(DOWN, false);
                aiDirection = 0;
            }
        }
        else if (verify(ringAhead) && !grappleState && scrRandom(100) <= ringGrabOdds[d])
        {
            if (ringAhead.state == ringAhead.STATE_READY)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(UP, false);
                scr42_PressButton(DOWN, false);
            }
        }
    }
    else if (grappleState == 2)
    {
        if (vertDirection == AIM_UP || vertDirection == 0)
        {
            if (scrRandom(100) <= upwardLaunchOdds[d] && hookLength <= 40 && grappleAngle == 90 && !specialMelee)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(DOWN, false);
            }
            else if (scrRandom(100) <= forwardLaunchOdds[d] && !specialMelee && ((aiDirection == RIGHT && grappleAngle > 90) || (aiDirection == LEFT && grappleAngle < 90)))
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(DOWN, false);
            }
        }
        else if (vertDirection == AIM_DOWN)
        {
            if (scrRandom(100) <= cancelDropOdds[d] && !specialMelee)
            {
                scr42_PressButton(F2, 1);
                scr42_PressButton(DOWN, true);
            }
        }
    }
    else if (grappleState == 3)
    {
        if (vertDirection == AIM_UP || vertDirection == AIM_DOWN)
            reps = 3;
        else
            reps = 1;
        
        repeat (reps)
        {
            if (scrRandom(100) <= letGoOdds[d])
            {
                scr42_PressButton(F2, 1);
                
                if (vertDirection == AIM_UP)
                    scr42_PressButton(DOWN, false);
                else if (vertDirection == AIM_DOWN)
                    scr42_PressButton(DOWN, true);
                else
                    scr42_PressButton(DOWN, scrChoose(24, false));
            }
        }
    }
}

if (verify(opp))
    scr42_AIBlockLogic();

if (willHit && !hurt && !invincible && !inBlock)
{
    if ((scr42_CheckLine(platAboveLine, o42_Platform) || scr42_CheckLine(platAboveLine, o42_Ceiling) || scr42_CheckLine(platAboveLine, o42_PlatformMoving)) && !scr42_CheckLine(platAboveLine, o42_Wall) && scrRandom(100) <= liftAwayOdds[d] && grappleState != 3)
    {
        scr42_PressButton(F2, 1);
        scr42_PressButton(UP, 1);
        scr42_PressButton(DOWN, false);
    }
    else if ((scr42_CheckLine(platAheadCloseLine, o42_Platform) || scr42_CheckLine(platAheadCloseLine, o42_Ceiling) || scr42_CheckLine(platAheadCloseLine, o42_PlatformMoving)) && !scr42_CheckLine(platAheadCloseLine, o42_Wall) && scrRandom(100) <= swingThroughOdds[d] && !grappleState)
    {
        scr42_PressButton(F2, 1);
        scr42_PressButton(DOWN, false);
        scr42_PressButton(UP, false);
    }
    else
    {
        scr42_AIEvasionLogic(true);
    }
}

scr42_AIClearMines();
var mineThreat = instance_place(x + (deltaX * 8), y + (deltaY * 8), o42_LandMine);

if (verify(mineThreat) && deltaY > 0 && !onGround && scrRandom(100) <= mineAvoidOdds[1] && !grappleState)
{
    if (aiDirection == 0)
        aiDirection = faceDirection;
    
    if (scr42_CheckLine(platAboveLine, o42_Platform) || scr42_CheckLine(platAboveLine, o42_Ceiling) || scr42_CheckLine(platAboveLine, o42_PlatformMoving))
    {
        scr42_PressButton(F2, 1);
        scr42_PressButton(UP, 1);
    }
    else if (x < mineThreat.x)
    {
        aiDirection = LEFT;
    }
    else
    {
        aiDirection = RIGHT;
    }
}

scr42_AIExecuteInputs();
