if (!verify(global.mmObj))
    exit;

if (!verify(o41_Game))
    exit;

if (deltaY < -1 && superJumpTimer > 0)
{
    scrSpriteColored(sprite_index, trailImage[1], trailX[1], trailY[1], faceDirection, 1, global.palette[16]);
    scrSpriteColored(sprite_index, trailImage[0], trailX[0], trailY[0], faceDirection, 1, 16777215);
    
    if ((timer % 4) == 0)
    {
        trailX[1] = trailX[0];
        trailY[1] = trailY[0];
        trailImage[1] = trailImage[0];
        trailX[0] = x;
        trailY[0] = y;
        trailImage[0] = image_index;
    }
}

if (!poisoned || global.mmUpgrades[UP_IMMUNE])
    scrFlicker(id, -1, 3, 3, x, y, faceDirection, 1, imageAngle);
else
    scrFlicker(id, global.palette[12], 6, 6, x, y, faceDirection, 1, imageAngle);

if (global.mmObj.on && !superSmall && itemGainedSprite == -1)
{
    var poisonFlicker = false;
    
    if (global.mmObj.poisoned && global.mmObj.type != o41_Barrel)
    {
        if ((floor(timer / 6) % 2) == 0)
            poisonFlicker = true;
    }
    
    if (global.mmObj.struggle && (!global.mmObj.underControl || global.mmObj.parachute))
    {
        global.mmObj.animTimer++;
        
        if (global.mmObj.animTimer >= global.mmObj.struggle)
        {
            global.mmObj.animTimer = 0;
            global.mmObj.animFrame++;
        }
    }
    else
    {
        global.mmObj.animFrame = global.mmObj.image;
    }
    
    if (global.mmObj.asymmetrical)
        global.mmObj.faceDirection = faceDirection;
    else
        global.mmObj.faceDirection = RIGHT;
    
    if (global.mmObj.hurtTimer)
        gpu_set_fog(true, c_white, 0, 0);
    else if (global.mmObj.poisoned && poisonFlicker && global.mmObj.type != o41_PoisonBlock)
        gpu_set_fog(true, global.palette[12], 0, 0);
    
    var shiftBack;
    
    if (aimingUp)
        shiftBack = -2 * faceDirection;
    else
        shiftBack = 0;
    
    if ((sprite_index == s41_MiniGrowingWithObj || sprite_index == s41_MiniGrowingWithObjChitin) && image_index >= 1)
    {
        draw_sprite_ext(global.mmObj.carrySprite, global.mmObj.animFrame, x + global.mmObj.shiftX, (y - 42) + global.mmObj.shiftY, global.mmObj.faceDirection, 1, 0, c_white, 1);
        
        if (global.mmObj.type == o41_Max)
            scr41_DrawMaxWings(x + global.mmObj.shiftX, (y - 42) + global.mmObj.shiftY);
    }
    else if (!inCrouch)
    {
        draw_sprite_ext(global.mmObj.carrySprite, global.mmObj.animFrame, x + global.mmObj.shiftX + shiftBack, (y - 22) + global.mmObj.shiftY, global.mmObj.faceDirection, 1, 0, c_white, 1);
        
        if (global.mmObj.type == o41_Max)
            scr41_DrawMaxWings(x + global.mmObj.shiftX + shiftBack, (y - 22) + global.mmObj.shiftY);
    }
    else
    {
        draw_sprite_ext(global.mmObj.carrySprite, global.mmObj.animFrame, x + global.mmObj.shiftX, (y - 17) + global.mmObj.shiftY, global.mmObj.faceDirection, 1, 0, c_white, 1);
        
        if (global.mmObj.type == o41_Max)
            scr41_DrawMaxWings(x + global.mmObj.shiftX, (y - 17) + global.mmObj.shiftY);
    }
    
    if (global.mmObj.hurtTimer)
        gpu_set_fog(false, c_white, 0, 0);
    else if (global.mmObj.poisoned && poisonFlicker && global.mmObj.type != o41_PoisonBlock)
        gpu_set_fog(false, global.palette[12], 0, 0);
}

if (itemGainedSprite != -1)
    draw_sprite(itemGainedSprite, itemGainedImage, x - 8 - (2 * faceDirection), y - 23);

if (inFrontOfDoor)
{
    if ((floor(inFrontOfDoor / 16) % 2) == 0)
        draw_sprite(s41_UpArrow, 0, x, y - 3 - 24);
}

if (debugSpy)
{
    if (global.mmLevel == LEVEL_SMALL && onGround)
    {
        scr41_SetMicroSeed(5);
        rewardRoll = scr41_GetRewardRoll(o41_Game.smallX, o41_Game.smallY);
        var alreadyVisited = false;
        
        with (o41_Game)
        {
            if (is_array(microVisited))
            {
                for (var i = 0; i < array_length(microVisited); i++)
                {
                    if (microVisited[i][0] == smallX && microVisited[i][1] == smallY)
                        alreadyVisited = true;
                }
            }
        }
        
        if (!alreadyVisited)
            draw_set_color(c_green);
        else
            draw_set_color(c_red);
        
        var k = 0;
        var rwdIndex = -1;
        
        while (k < rewardRoll)
        {
            rwdIndex++;
            k += RWD_ODDS[rwdIndex];
        }
        
        draw_text(x - 8, y - 24, string(rwdIndex));
        scr41_SetMicroSeed(17);
        var caveRoll = scrIRandomRange(1, o41_Game.ODDS_CAVE);
        
        if (caveRoll == 1)
        {
            draw_set_color(c_blue);
            draw_text(x, y, "*");
        }
    }
}

if (debugSpy)
{
    draw_set_color(c_red);
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, 1);
}
