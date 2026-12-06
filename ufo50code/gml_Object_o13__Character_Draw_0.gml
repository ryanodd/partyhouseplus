if (!verify(o13_Game))
    exit;

if (hiddenInObj && (inRoll || postRoll))
{
    carryAnimationTimer++;
    var animFrame = floor(carryAnimationTimer / 4) % 4;
    draw_sprite(s13_BarrelRolling, animFrame, x - 8, y - 8);
    exit;
}

draw_sprite_ext(sprite_index, image_index, x, y, faceDirection, 1, spriteAngle, c_white, 1);

if (objIndex != -4)
{
    var aimShift = 0;
    
    if (aimDirection == AIM_ANGLE_UP)
        aimShift = faceDirection * -2;
    
    var crouchShift = 0;
    
    if (hiddenInObj)
        crouchShift = 32;
    else if (inCrouch || postRoll)
        crouchShift = 16;
    
    var animFrame = objImage;
    
    if (objAnimated && deltaY > 0)
    {
        carryAnimationTimer++;
        animFrame = floor(carryAnimationTimer / 5) % 2;
    }
    
    if (objArmed)
    {
        var flickerColor;
        
        if (objTeam == 0)
            flickerColor = 16777215;
        
        if (objTeam == 1)
            flickerColor = global.palette[9];
        
        if (objTeam == 2)
            flickerColor = global.palette[12];
        
        if (faceDirection == RIGHT || !objBiDirectional)
            scrFlickerExt(objSprite, animFrame, flickerColor, 24, 6, (x - 8) + aimShift, (y - 40) + crouchShift, 1, 1, 0);
        else
            scrFlickerExt(objSprite, animFrame, flickerColor, 24, 6, x + 8 + aimShift, (y - 40) + crouchShift, -1, 1, 0);
    }
    else if (faceDirection == RIGHT || !objBiDirectional)
    {
        draw_sprite_ext(objSprite, animFrame, (x - 8) + aimShift, (y - 40) + crouchShift, 1, 1, 0, c_white, 1);
    }
    else
    {
        draw_sprite_ext(objSprite, animFrame, x + 8 + aimShift, (y - 40) + crouchShift, -1, 1, 0, c_white, 1);
    }
}

if (dizzyTimer && onGround && deltaX == 0)
{
    if (!frozen)
        dizzyAnimationTimer++;
    
    if (dizzyAnimationTimer >= 5)
    {
        dizzyAnimationTimer = 0;
        dizzyFrame++;
        
        if (dizzyFrame > 2)
            dizzyFrame = 0;
    }
    
    draw_sprite(s13_DizzyStars, dizzyFrame, bbox_left - 4, bbox_top - 16 - BBOX_SHIFT);
    
    if (active)
    {
        var meterFrame;
        
        if (controller > 0)
            meterFrame = ceil(dizzyTimer / (DIZZY_TIME_PLAYER * 0.125));
        else
            meterFrame = ceil(dizzyTimer / (DIZZY_TIME_AI * 0.125));
        
        draw_sprite(s13_DizzyMeter, meterFrame, x - 16, y + 8);
    }
}
else if (bullets > 1 && loaded && onGround && !fireTimer && stillTimer >= 8)
{
    draw_sprite(s13_Ammo, bullets - 2, bbox_left - 4, bbox_top - 12 - BBOX_SHIFT);
}

if (hp > 1 && !fireTimer)
{
    if (!frozen)
        horseshoeAngle += 5;
    
    draw_sprite(s13_Horseshoe, 0, round(x + (dcos(horseshoeAngle) * 20)), round(y - 8 - (dsin(horseshoeAngle) * 20)));
    draw_sprite(s13_Horseshoe, 0, round(x - (dcos(horseshoeAngle) * 20)), round((y - 8) + (dsin(horseshoeAngle) * 20)));
}

if (powerUps[PU_JUMP] && onGround && !punching && aimDirection != AIM_ANGLE_UP && deltaX == 0 && !inCrouch)
    draw_sprite_ext(sprite_index, FRAME_WING_BOOTS, x, y, faceDirection, 1, 0, c_white, 1);

if (powerUps[PU_JUMP] && !onGround && active && !onLadder && deltaY < 0 && !frozen)
{
    if (!frozen)
        jumpStarTimer++;
    
    if ((jumpStarTimer % 6) == 0)
    {
        var fx = scrFX(s13_StarTrails, 1/3, x - deltaX, y - deltaY);
        fx.depth = 35;
    }
}

if (loading)
{
    var loadFrame = ceil(loadTimer / (LOAD_TIME * 0.125));
    
    if (!powerUps[PU_DRAW])
        draw_sprite(s13_LoadMeter, loadFrame, x - 16, y - 32);
    else
        draw_sprite(s13_LoadMeterFast, loadFrame, x - 16, y - 32);
}

if (controller == 0 && !frozen && !dizzyTimer && !fireTimer && hasHat && (o13_Game.state == o13_Game.STATE_TURN_GO || o13_Game.state == o13_Game.STATE_TURN_READY))
{
    if (onLadder && o13_Game.flicker16)
    {
        if (ladderYDir == -1)
            draw_sprite(s13_AIcons, 0, x - 4, y - 32);
        
        if (ladderYDir == 1)
            draw_sprite(s13_AIcons, 1, x - 4, y + 8);
    }
    else if (sawPlayer && o13_Game.flicker16)
    {
        var showIcon = true;
        
        with (oFxDummy)
        {
        }
        
        if (showIcon)
            draw_sprite(s13_AIcons, 2, x - 4, bbox_top - 8 - BBOX_SHIFT);
    }
    else if (mode == CHASE && o13_Game.flicker16)
    {
        var showIcon = true;
        
        with (oFxDummy)
        {
        }
        
        if (showIcon)
            draw_sprite(s13_AIcons, 3, x - 4, bbox_top - 8 - BBOX_SHIFT);
    }
}
