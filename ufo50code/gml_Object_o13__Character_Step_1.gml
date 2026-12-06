if (!instance_exists(o13_Game))
    exit;

scr13_SetGunOrigin();

if (scr13_ReadyToShoot() && !frozen && onWatch)
{
    var target = scr13_AutoFireCheck(xF, yF, angleF, team);
    
    if (instance_exists(target))
    {
        with (o13_Game)
        {
            if (stateBGM < 10 && global.numPlayers == 1)
            {
                muteBGM();
                stateBGM = 10;
            }
        }
        
        if (target.type == OBJ_CHARACTER)
            scr13_SpottedPlayer(false, target);
        else
            scr13_BecomeAlert(false, target.x, target.y);
        
        var black = true;
        
        if (instance_position(x + xF, y + yF, target))
            black = false;
        
        scr13_Fire(x + xF, y + yF, angleF, 8, powerUps[PU_EXPLODE], 2, black);
        scr13_CameraGotoAction(x, y);
        
        if (controller != 0)
            scr13_OnScreenMessageAlt("auto_fire", 96, x, y - 40);
    }
}

if (scr13_HandsFree() && !frozen && onWatch)
{
    var punchTarget = scr13_PunchCheck(o13__Character);
    
    if (instance_exists(punchTarget))
    {
        if (punchTarget.team != team && (!punchTarget.hiddenInObj || inRoll) && (punchTarget.controller != 0 || punchTarget.mode == CHASE))
        {
            autoPunchSoundTrig = true;
            punching = true;
            animationTimer = 0;
            scr13_SpottedPlayer(false, punchTarget);
            onWatch = false;
            scr13_FreezeFrame(PUNCH_TIME, id, true);
            
            if (punchTarget != o13_Game.activeChar)
                scr13_CameraGotoAction(x, y);
            
            if (controller != 0)
                scr13_OnScreenMessageAlt("auto_punch", 96, x, y - 40);
        }
    }
}

if (controller == 0 && !frozen && hp > 0 && !dizzyTimer && (onGround || onLadder) && !fireTimer && !alreadyPunched)
{
    scr13_SetGunOrigin();
    var target = scr13_SightCheck(xF, yF, angleF);
    
    if ((angleF % 180) == 0 && !instance_exists(target))
    {
        target = scr13_SightCheck(xF, ORIGIN_CROUCH_Y, angleF);
        
        if (instance_exists(target))
        {
            var blocked = collision_line(x + xF, y + yF, (bboxRight(target) + target.bbox_left) / 2, y + yF, oJPlat___Wall, 0, 1);
            
            if (instance_exists(blocked))
                target = -4;
            else if (target.type == OBJ_CHARACTER && !target.onGround)
                target = -4;
            else if (target.type != OBJ_CHARACTER)
                target = -4;
        }
    }
    
    if (instance_exists(target))
    {
        if (target.type == OBJ_CHARACTER && target.team == 1)
        {
            scr13_SpottedPlayer(true, target);
        }
        else if (target.type == OBJ_THROWN && mode != CHASE)
        {
            if (instance_exists(target.thrower))
                scr13_BecomeAlert(true, target.thrower.x, target.thrower.y);
            else
                scr13_BecomeAlert(true, target.x, target.y - 64);
        }
        else if (target.type == OBJ_CHARACTER && target.team == 2)
        {
            if (target.damageX != 0 || target.damageY != 0)
            {
                scr13_BecomeAlert(true, target.damageX, target.damageY);
                target.damageX = 0;
                target.damageY = 0;
            }
        }
        else if (target.type == OBJ_NONE)
        {
            if (instance_number(o13_Switch) > 0)
                scr13_BecomeAlert(true, o13_Switch.x + 8 + (faceDirection * 32), o13_Switch.y + 8);
            
            with (target)
                instance_destroy();
        }
    }
    
    var robberTouching = instance_place(x, y, o13_Robber);
    
    if (instance_exists(robberTouching))
    {
        if (!robberTouching.hiddenInObj && !sawPlayer)
            scr13_SpottedPlayer(true, robberTouching);
    }
}

if (objIndex == -4)
    exit;

if (!objOnWatch)
    exit;

if (!objArmed)
    exit;

var gatX, gatY, gatAng;

if (faceDirection == RIGHT)
{
    gatX = 12;
    gatY = (-32 + (inCrouch * 16)) - 4;
    gatAng = 0;
}
else
{
    gatX = -12;
    gatY = (-32 + (inCrouch * 16)) - 4;
    gatAng = 180;
}

scr13_ObjectFire(gatX, gatY, gatAng);
