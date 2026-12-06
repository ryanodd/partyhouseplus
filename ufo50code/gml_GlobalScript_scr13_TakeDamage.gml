function scr13_TakeDamage(arg0, arg1, arg2)
{
    if (!verify(o13_Game))
        exit;
    
    hp -= arg0;
    scrJPlat_Accelerate(id, arg1, arg2, 0, 0);
    
    if (onLadder)
        scr13_ReleaseLadder();
    
    aimDirection = AIM_STRAIGHT;
    inRoll = false;
    crashingDown = false;
    loading = false;
    pushTimer = false;
    punching = false;
    throwDelay = 0;
    damageX = x;
    damageY = y;
    
    if (active)
        disableMovement = false;
    
    if (objIndex != -4)
    {
        var obj = instance_create(bbox_left - 4, bbox_top, o13__Thrown);
        scr13_ObjectCopy(id, obj);
        obj.thrower = id;
        obj.harmlessTimer = 32;
        obj.x = scrQuantize(obj.x, 8);
        obj.aX = obj.x;
        obj.defused = true;
        
        if (hiddenInObj)
            obj.objHP = 0;
        
        if (objBiDirectional)
            obj.objFaceDirection = faceDirection;
        
        scrJPlat_ObjectExitWall(obj, true);
        scr13_ObjectClear();
    }
    
    if (arg0 > 0)
        invincibleTimer = 16;
    
    if (arg0 == 0)
    {
        if (controller > 0)
        {
            dizzyTimer = DIZZY_TIME_PLAYER;
        }
        else
        {
            dizzyTimer = DIZZY_TIME_AI;
            var attackedFromDir = -arg1 / abs(arg1);
            scr13_BecomeAlert(false, x + (attackedFromDir * 96), y);
        }
    }
    
    if (hp <= 1 && powerUps[PU_HP])
    {
        with (o13_Game)
            scrSfx(soundShieldBreak, 80);
        
        powerUps[PU_HP] = false;
        var shoeX = round(x + (dcos(horseshoeAngle) * 20));
        var shoeY = round(y - 8 - (dsin(horseshoeAngle) * 20));
        var shrapnel = instance_create(shoeX, shoeY, o13_Shrapnel);
        shrapnel.image_index = SHRAPNEL_HORSESHOE;
        scrJPlat_Accelerate(shrapnel, -2, -4, 1, 0);
        shoeX = round(x - (dcos(horseshoeAngle) * 20));
        shoeY = round((y - 8) + (dsin(horseshoeAngle) * 20));
        shrapnel = instance_create(shoeX, shoeY, o13_Shrapnel);
        shrapnel.image_index = SHRAPNEL_HORSESHOE;
        scrJPlat_Accelerate(shrapnel, 2, -4, 1, 0);
        scr13_FreezeFrame(24, -4, false);
    }
    
    if (hp <= 0 && hasHat)
    {
        var charDir;
        
        if (deltaX != 0)
            charDir = deltaX / abs(deltaX);
        else
            charDir = scrChoose(-1, 1);
        
        var shrap = instance_create(x - (4 * charDir), y - 24, o13_Shrapnel);
        shrap.sprite_index = sprite_index;
        shrap.image_index = FRAME_HAT;
        
        if (deltaX != 0)
            scrJPlat_Accelerate(shrap, -charDir, -5, 1, 0);
        else
            scrJPlat_Accelerate(shrap, scrChoose(-3, 3), -5, 1, 0);
        
        if (charDir == 1)
            shrap.image_angle = 90;
        else
            shrap.image_angle = 270;
        
        hasHat = false;
        inCrouch = false;
        disableMovement = true;
        ignoreWalls = true;
        ignoreFloor = true;
        onLadder = false;
        
        if (controller > 0 && id == o13_Game.activeChar)
        {
            with (o13_Game)
                stateBGM = 15;
            
            scr13_FreezeFrame(32, -4, true);
        }
        else
        {
            scr13_FreezeFrame(16, -4, false);
        }
        
        if (controller > 0)
            scr13_CameraGotoAction(x, y);
    }
    else if (controller > 0)
    {
        scr13_FreezeFrame(24, -4, false);
        scr13_CameraGotoAction(x, y);
    }
}
