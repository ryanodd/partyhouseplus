if (!verify(o21_Game) || !verify(o21_Camera) || !verify(aimerID))
    exit;

if (disableWaldorf)
    exit;

if (xShake)
    xShake--;

if (flapDelta)
{
    if (state != FLAPPING)
        flapDelta--;
    else
        flapDelta -= 2;
    
    if (flapDelta < 0)
        flapDelta = 0;
}

if (state == FLYING)
{
    TERMINAL_VELOCITY = TERMINAL_NORMAL;
    SPEED_LIMIT = SPEED_LIMIT_NORMAL;
    FRICTION = FRICTION_FLYING;
    ignoreFloor = false;
}
else if (balloon)
{
    TERMINAL_VELOCITY = TERMINAL_BALLOON;
    SPEED_LIMIT = SPEED_LIMIT_BALLOON;
    FRICTION = FRICTION_NORMAL;
    ignoreFloor = false;
}
else
{
    TERMINAL_VELOCITY = TERMINAL_NORMAL;
    SPEED_LIMIT = SPEED_LIMIT_NORMAL;
    FRICTION = FRICTION_NORMAL;
    ignoreFloor = false;
}

if (state == RESCUED)
{
    gravityOn = false;
    ignoreWalls = true;
    ignoreFloor = true;
    deltaX = 0;
    deltaY = 0;
    balloon = false;
    
    if (verify(lastPlat))
    {
        var centerX = lastPlat.x + round((bboxRight(lastPlat) - lastPlat.bbox_left) / 2);
        
        if (abs(centerX - x) <= 4 && y <= (lastPlat.y - 16))
        {
            with (puffin)
                state = LEAVING;
            
            puffin = -4;
            gravityOn = true;
            ignoreFloor = false;
            ignoreWalls = false;
            puffinCount--;
            state = JUMPING;
        }
    }
    else
    {
        with (puffin)
            state = LEAVING;
        
        puffin = -4;
        gravityOn = true;
        ignoreFloor = false;
        ignoreWalls = false;
        state = JUMPING;
    }
}
else if (state == SEARCHING)
{
    event_inherited();
    
    if ((deltaX != 0 && carrierX == 0) || deltaY != 0)
    {
        state = RESTING;
        exit;
    }
    
    scrGetInput(controller);
    __view_set(e__VW.HBorder, 0, 192);
    __view_set(e__VW.VBorder, 0, 108);
    
    if (holdLeft)
        o21_Camera.x -= 3;
    
    if (holdRight)
        o21_Camera.x += 3;
    
    if (holdUp)
        o21_Camera.y -= 3;
    
    if (holdDown)
        o21_Camera.y += 3;
    
    if (o21_Camera.x < 192)
        o21_Camera.x = 192;
    
    if (o21_Camera.x > (room_width - 192))
        o21_Camera.x = room_width - 192;
    
    if (o21_Camera.y < 108)
        o21_Camera.y = 108;
    
    if (o21_Camera.y > (room_height - 108))
        o21_Camera.y = room_height - 108;
    
    if (o21_Camera.x > (searchStartX + 768))
        o21_Camera.x = searchStartX + 768;
    
    if (o21_Camera.x < (searchStartX - 768))
        o21_Camera.x = searchStartX - 768;
    
    if (fire1pressed || fire2pressed)
    {
        __view_set(e__VW.HBorder, 0, 170);
        __view_set(e__VW.VBorder, 0, 100);
        o21_Camera.x = x;
        o21_Camera.y = y;
        o21_Game.searching = false;
        state = RESTING;
    }
}
else if (state == HARPOONING)
{
    gravityOn = false;
    windOffTimer = 48;
    event_inherited();
    
    if (harpoonState == 0)
    {
        harpoonX += (4 * dcos(aimerAngle));
        harpoonY += (-4 * dsin(aimerAngle));
        var pig = collision_rectangle(harpoonX - 4, harpoonY - 4, harpoonX + 3, harpoonY + 3, o21_Pig, false, false);
        
        if (verify(pig))
        {
            scrSfx(o21_Game.soundBump, 58);
            scrFX(s21_Pow, 0.5, round((harpoonX + pig.x) / 2), round((harpoonY + pig.y) / 2));
            scrFFrame(8);
            
            if (harpoonX < pig.x)
                scrJPlat_Accelerate(pig.id, 6, -2, 1, 1);
            else
                scrJPlat_Accelerate(pig.id, -6, -2, 1, 1);
            
            state = RESTING;
            gravityOn = true;
        }
        
        var squid = collision_rectangle(harpoonX - 4, harpoonY - 4, harpoonX + 3, harpoonY + 3, o21_Squid, false, false);
        
        if (verify(squid))
        {
            scrSfx(o21_Game.soundKeyGen, 65);
            scrFX(s21_Pow, 0.5, round((harpoonX + squid.x) / 2), round((harpoonY + squid.y) / 2));
            scrFFrame(8);
            var newKey = instance_create(squid.x - 16, squid.y, o21_Key);
            
            with (newKey)
                degreePos = 0;
            
            with (squid)
                instance_destroy();
            
            state = RESTING;
            gravityOn = true;
        }
        
        if (!onGround || deltaX != 0)
        {
            state = RESTING;
            gravityOn = true;
        }
        
        var plat = collision_rectangle(harpoonX - 4, harpoonY - 4, harpoonX + 3, harpoonY + 3, o21_Platform, false, false);
        
        if (!verify(plat))
            plat = collision_rectangle(harpoonX - 4, harpoonY - 4, harpoonX + 3, harpoonY + 3, o21_PlatformDisintegrating, false, false);
        
        if (!verify(plat))
            plat = collision_rectangle(harpoonX - 4, harpoonY - 4, harpoonX + 3, harpoonY + 3, o21_Block, false, false);
        
        if (!verify(plat))
            plat = collision_rectangle(harpoonX - 4, harpoonY - 4, harpoonX + 3, harpoonY + 3, o21_PlatformMoving, false, false);
        
        if (verify(plat))
        {
            scrSfx(o21_Game.soundHarpoonLatch, 51);
            harpoonState = 1;
            harpoonLength = point_distance(x, y, harpoonX, harpoonY);
            harpStartX = x;
            harpStartY = y;
            harpoonPlat = plat;
        }
        
        if (harpoonX < (camera_get_view_x(view_get_camera(0)) - 48) || harpoonX > (camera_get_view_x(view_get_camera(0)) + 384 + 48) || harpoonY < (camera_get_view_y(view_get_camera(0)) - 48) || harpoonY > (camera_get_view_y(view_get_camera(0)) + 216 + 48))
            harpoonState = 2;
    }
    else if (harpoonState == 1)
    {
        with (harpoonPlat)
        {
            if (object_index == o21_PlatformMoving)
                stopTimer = 64;
        }
        
        scrJPlat_Accelerate(id, 4 * dcos(aimerAngle), -4 * dsin(aimerAngle), 1, false);
        
        if ((abs(x - harpoonX) < 4 && abs(y - harpoonY) < 4) || point_distance(harpStartX, harpStartY, x, y) > harpoonLength)
        {
            state = RESTING;
            gravityOn = true;
            
            if (!onGround)
                scrJPlat_Accelerate(id, 0, -1.6, 1, 0);
            else
                scrJPlat_Accelerate(id, 0, 0, faceDirection, 0);
            
            harpoonPlat = -4;
        }
        
        if (touchRight || touchLeft || touchCeiling || bounceX != 0 || bounceY != 0)
        {
            state = RESTING;
            gravityOn = true;
            harpoonPlat = -4;
        }
    }
    else if (harpoonState == 2)
    {
        var retractAngle = point_direction(harpoonX, harpoonY, x, y);
        harpoonX += (8 * dcos(retractAngle));
        harpoonY += (-8 * dsin(retractAngle));
        var home = collision_rectangle(harpoonX - 8, harpoonY - 8, harpoonX + 7, harpoonY + 7, id, false, false);
        
        if (verify(home))
        {
            state = RESTING;
            gravityOn = true;
            harpoonPlat = -4;
        }
    }
}
else if (state == FLYING)
{
    gravityOn = false;
    event_inherited();
    scrGetInput(controller);
    
    if (propellerTime == PROPELLER_TIME && (pressUp || pressRight || pressDown || pressUp || fire2pressed || deltaX != 0 || deltaY != 0))
    {
        scrSfx(o21_Game.soundPropellerStart, 60);
        propellerTime--;
    }
    
    var flySpeed = 0.08;
    var limit = 1.2;
    
    if (holdLeft)
    {
        faceDirection = LEFT;
        
        if (deltaX > -limit)
            scrJPlat_Accelerate(id, -flySpeed, 0, 1, 1);
    }
    else if (holdRight)
    {
        faceDirection = RIGHT;
        
        if (deltaX < limit)
            scrJPlat_Accelerate(id, flySpeed, 0, 1, 1);
    }
    
    if (holdUp)
    {
        if (deltaY > -limit)
            scrJPlat_Accelerate(id, 0, -flySpeed, 1, 1);
    }
    else if (holdDown)
    {
        if (deltaY < limit)
            scrJPlat_Accelerate(id, 0, flySpeed, 1, 1);
    }
    
    if (!holdLeft && !holdRight && !holdUp && !holdDown)
    {
        var deaccel = 0.1;
        
        if (deltaX > 0)
        {
            deltaX -= deaccel;
            
            if (deltaX < 0)
                deltaX = 0;
        }
        
        if (deltaX < 0)
        {
            deltaX += deaccel;
            
            if (deltaX > 0)
                deltaX = 0;
        }
        
        if (deltaY > 0)
        {
            deltaY -= deaccel;
            
            if (deltaY < 0)
                deltaY = 0;
        }
        
        if (deltaY < 0)
        {
            deltaY += deaccel;
            
            if (deltaY > 0)
                deltaY = 0;
        }
    }
    
    var pig = collision_rectangle(x - 16, y - 40, x + 16, y - 32, o21_Pig, false, false);
    
    if (verify(pig))
    {
        scrSfx(o21_Game.soundBump, 70);
        scrFX(s21_Pow, 0.5, round((x + pig.x) / 2), round(((y - 36) + pig.y) / 2));
        scrFFrame(8);
        
        with (pig)
            instance_destroy();
    }
    
    var squid = collision_rectangle(x - 16, y - 40, x + 16, y - 32, o21_Squid, false, false);
    
    if (verify(squid))
    {
        scrSfx(o21_Game.soundKeyGen, 70);
        scrFX(s21_Pow, 0.5, round((x + squid.x) / 2), round(((y - 36) + squid.y) / 2));
        scrFFrame(8);
        var newKey = instance_create(squid.x - 16, squid.y, o21_Key);
        
        with (newKey)
            degreePos = 0;
        
        with (squid)
            instance_destroy();
    }
    
    if (propellerTime == PROPELLER_TIME && fire1pressed)
    {
        scrSfx(o21_Game.soundItemUnequip, 40);
        state = RESTING;
        scrFX(s21_CloudPuff, 0.2, x, y - 16);
        items[ITEM_PROPELLER]++;
        itemSel = 0;
    }
    
    if (propellerTime < PROPELLER_TIME)
        propellerTime--;
    
    if (propellerTime <= 0)
    {
        state = RESTING;
        gravityOn = true;
        windOffTimer = 48;
        deltaX = 0;
        
        if (faceDirection == RIGHT && aimerAngle > 90)
            aimerAngle = 180 - aimerAngle;
        else if (faceDirection == LEFT && aimerAngle < 90)
            aimerAngle = 180 - aimerAngle;
    }
}
else if (state == SHOPPING)
{
    if (textMessagePos < textMessageLength && textMessageFull != "")
    {
        with (penguin)
            image_speed = 0.15;
        
        penguinTalkTimer = 32;
    }
    else if (penguinTalkTimer)
    {
        with (penguin)
            image_speed = 0.15;
        
        penguinTalkTimer--;
    }
    else
    {
        with (penguin)
        {
            image_index = 0;
            image_speed = 0;
        }
    }
    
    faceDirection = RIGHT;
    aimerAngle = 0;
    event_inherited();
    
    if (bounceX != 0 || bounceY != 0 || verify(bounceID))
    {
        mute(o21_Game.soundText);
        scrSfx(o21_Game.soundPoof, 50);
        state = RESTING;
        
        with (penguin)
        {
            scrFX(s21_CloudPuff, 0.2, x + 16, y);
            scrFX(s21_CloudPuff, 0.2, x + 16, y + 16);
            scrFX(s21_CloudPuff, 0.2, x + 16, y + 32);
            instance_destroy();
        }
        
        with (provisions)
        {
            scrFX(s21_CloudPuff, 0.2, x + 8, y);
            scrFX(s21_CloudPuff, 0.2, x + 24, y);
            scrFX(s21_CloudPuff, 0.2, x + 8, y + 24);
            scrFX(s21_CloudPuff, 0.2, x + 24, y + 24);
            instance_destroy();
        }
        
        penguin = -4;
        provisions = -4;
        itemSel = 0;
        exit;
    }
    
    if (shopPause)
    {
        scrGetInput(controller);
        
        if (textMessagePos == textMessageLength)
            mute(o21_Game.soundText);
        
        if (fire2pressed && textMessagePos < textMessageLength)
        {
            mute(o21_Game.soundText);
            textMessagePos = textMessageLength;
        }
        else if (fire2pressed)
        {
            scrSfx(o21_Game.soundShopNavi, 40);
            shopPause = false;
        }
    }
    else
    {
        if (!shopFlash[0] && !shopFlash[1])
            scrGetInput(controller);
        
        if (pressUp)
            buyPos--;
        else if (pressDown)
            buyPos++;
        
        if (buyPos < 0)
            buyPos = 2;
        
        if (buyPos > 2)
            buyPos = 0;
        
        if (buyPos != oldBuyPos)
        {
            scrSfx(o21_Game.soundShopNavi, 41);
            oldBuyPos = buyPos;
            
            if (buyPos == 2)
                scrMessageSet(scrString("shop_exit_2"));
            else
                scrMessageSet(itemDesc[shopItem[buyPos]]);
            
            scrMessageInsertBreaks(160);
        }
        
        if (fire2pressed)
        {
            fire2pressed = false;
            
            if (buyPos == 2)
            {
                scrSfx(o21_Game.soundPoof, 50);
                state = RESTING;
                
                with (penguin)
                {
                    scrFX(s21_CloudPuff, 0.2, x + 16, y);
                    scrFX(s21_CloudPuff, 0.2, x + 16, y + 16);
                    scrFX(s21_CloudPuff, 0.2, x + 16, y + 32);
                    instance_destroy();
                }
                
                with (provisions)
                {
                    scrFX(s21_CloudPuff, 0.2, x + 8, y);
                    scrFX(s21_CloudPuff, 0.2, x + 24, y);
                    scrFX(s21_CloudPuff, 0.2, x + 8, y + 24);
                    scrFX(s21_CloudPuff, 0.2, x + 24, y + 24);
                    instance_destroy();
                }
                
                penguin = -4;
                provisions = -4;
                exit;
            }
            else
            {
                var currItem = shopItem[buyPos];
                
                if (items[currItem] >= 99)
                {
                    scrSfx(o21_Game.soundShopNope, 42);
                    scrMessageSet(scrString("shop_buy_3"));
                    scrMessageInsertBreaks(160);
                    textMessagePos = textMessageLength;
                    penguinTalkTimer = 32;
                }
                else if (o21_Game.targetShells >= itemCost[currItem])
                {
                    scrSfx(o21_Game.soundShopBuy, 43);
                    o21_Game.targetShells -= itemCost[currItem];
                    o21_Game.shells -= itemCost[currItem];
                    scrMessageSet(scrString("shop_buy_1"));
                    scrMessageInsertBreaks(160);
                    textMessagePos = textMessageLength;
                    items[currItem]++;
                    shopFlash[buyPos] = 16;
                    penguinTalkTimer = 32;
                }
                else
                {
                    scrSfx(o21_Game.soundShopNope, 42);
                    scrMessageSet(scrString("shop_buy_2"));
                    scrMessageInsertBreaks(160);
                    textMessagePos = textMessageLength;
                    penguinTalkTimer = 32;
                }
            }
        }
    }
}
else if (state == READING)
{
    event_inherited();
    
    if (bounceX != 0 || bounceY != 0 || verify(bounceID))
    {
        mute(o21_Game.soundText);
        scrSfx(o21_Game.soundPoof, 50);
        state = RESTING;
        var signHere = instance_place(x, y, o21_Sign);
        
        with (signHere)
        {
            scrFX(s21_CloudPuff, 0.2, x + 8, y);
            scrFX(s21_CloudPuff, 0.2, x + 24, y);
            scrFX(s21_CloudPuff, 0.2, x + 8, y + 24);
            scrFX(s21_CloudPuff, 0.2, x + 24, y + 24);
            instance_destroy();
        }
        
        exit;
    }
    
    scrGetInput(controller);
    
    if (textMessagePos == textMessageLength)
        mute(o21_Game.soundText);
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        mute(o21_Game.soundText);
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        scrSfx(o21_Game.soundPoof, 50);
        state = RESTING;
        var signHere = instance_place(x, y, o21_Sign);
        
        with (signHere)
        {
            scrFX(s21_CloudPuff, 0.2, x + 8, y);
            scrFX(s21_CloudPuff, 0.2, x + 24, y);
            scrFX(s21_CloudPuff, 0.2, x + 8, y + 24);
            scrFX(s21_CloudPuff, 0.2, x + 24, y + 24);
            instance_destroy();
        }
        
        exit;
    }
}
else if (state == LISTENING)
{
    event_inherited();
}
else
{
    event_inherited();
    
    if (onGround && deltaX == 0 && o21_Game.numPlayers == 1 && o21_Game.state == o21_Game.STATE_PLAY)
    {
        var plat = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o21_Platform, 0, 1);
        
        if (!verify(plat))
            plat = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o21_Block, 0, 1);
        
        if (!verify(plat))
            plat = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o21_PlatformMoving, 0, 1);
        
        if (verify(plat))
        {
            if (plat != lastPlat)
            {
                lastPlat = plat;
                var denom = room_width - o21_Game.LEVEL_START_PAD - o21_Game.LEVEL_END_PAD;
                var num = x - o21_Game.LEVEL_START_PAD;
                o21_Game.targetPercent = round((num / denom) * 100);
                
                if (o21_Game.targetPercent >= 98)
                    o21_Game.targetPercent = 98;
                
                with (o21_Game)
                {
                    if (journeyTimer >= (SUNSET_TIME * 3))
                        bgTileSet = 3;
                    else if (journeyTimer >= (SUNSET_TIME * 2))
                        bgTileSet = 2;
                    else if (journeyTimer >= SUNSET_TIME)
                        bgTileSet = 1;
                }
                
                if (!instance_place(x, y, o21_Weathervane))
                {
                    with (o21_Game)
                    {
                        if (windIndex < array_length(windChanges))
                        {
                            while (targetPercent >= windChanges[windIndex][0])
                            {
                                windDirection = windChanges[windIndex][1];
                                windIndex++;
                                
                                if (windIndex >= array_length(windChanges))
                                    break;
                            }
                        }
                    }
                }
            }
        }
    }
    
    if (balloon && !onGround)
        balloon = 2;
    
    if (onGround && balloon == 2)
    {
        items[itemSel]--;
        balloon = false;
        itemSel = 0;
    }
    
    if (balloon == 2 && itemSel != ITEM_BALLOON)
    {
        items[itemSel]--;
        balloon = false;
        itemSel = 0;
    }
    
    if (balloon && !onGround)
    {
        var squid = collision_rectangle(x - 8, y - 32, x - 1, y - 25, o21_Squid, false, true);
        
        if (verify(squid))
        {
            items[itemSel]--;
            balloon = false;
            itemSel = 0;
            scrFX(s21_Pow, 0.2, x - 8, y - 32);
            
            with (o21_Game)
                scrSfx(soundNoFuel, 60);
        }
    }
    
    scrGetInput(controller);
    
    if (instance_exists(o21_Beachball))
        scrInputClear();
    
    if (state != ITEM_SELECT)
    {
        if (holdUp)
        {
            if (aimerAngle > 90)
                aimerAngle--;
            else if (aimerAngle < 90)
                aimerAngle++;
        }
        
        if (holdDown)
        {
            if (faceDirection == RIGHT)
                aimerAngle--;
            
            if (faceDirection == LEFT)
                aimerAngle++;
            
            if (aimerAngle < -45)
                aimerAngle = -45;
            
            if (aimerAngle > 225)
                aimerAngle = 225;
        }
        
        if (holdRight)
        {
            if (onGround && aimerAngle > 90)
                aimerAngle = 180 - aimerAngle;
            
            if (onGround)
                faceDirection = RIGHT;
            
            if (onGround && state != CHARGING && abs(deltaX) <= MOVE_MAX_SPEED && bounceX == 0)
            {
                scrJPlat_Accelerate(id, MOVE_SPEED, 0, faceDirection, 1);
                
                if (deltaX > MOVE_MAX_SPEED)
                    deltaX = MOVE_MAX_SPEED;
            }
        }
        else if (holdLeft)
        {
            if (onGround && aimerAngle < 90)
                aimerAngle = 180 - aimerAngle;
            
            if (onGround)
                faceDirection = LEFT;
            
            if (onGround && state != CHARGING && abs(deltaX) <= MOVE_MAX_SPEED && bounceX == 0)
            {
                scrJPlat_Accelerate(id, MOVE_SPEED, 0, faceDirection, 1);
                
                if (deltaX < -MOVE_MAX_SPEED)
                    deltaX = -MOVE_MAX_SPEED;
            }
        }
    }
    else if (!selectTimer)
    {
        var oldPos = itemSel;
        
        if (pressLeft)
        {
            do
            {
                itemSel--;
                
                if (itemSel < 0)
                    itemSel = NUM_ITEMS - 1;
            }
            until (items[itemSel]);
        }
        else if (pressRight)
        {
            do
            {
                itemSel++;
                
                if (itemSel > (NUM_ITEMS - 1))
                    itemSel = 0;
            }
            until (items[itemSel]);
        }
        
        if (itemSel != oldPos)
            scrSfx(o21_Game.soundItemNavi, 41);
    }
    
    if (fire1pressed && itemSel == 0 && onGround && state == RESTING && o21_Game.numPlayers == 1)
    {
        scrSfx(o21_Game.soundItemNavi, 40);
        state = ITEM_SELECT;
    }
    else if (!fire1 && state == ITEM_SELECT && !selectTimer)
    {
        if (itemSel == 0)
        {
            scrSfx(o21_Game.soundItemExit, 42);
            state = RESTING;
        }
        else
        {
            scrSfx(o21_Game.soundItemEquip, 42);
            selectTimer = 32;
        }
    }
    else if (state == ITEM_SELECT && selectTimer)
    {
        selectTimer--;
        
        if (selectTimer <= 0)
        {
            state = RESTING;
            
            if (balloon && itemSel != ITEM_BALLOON)
            {
                balloon = false;
                items[ITEM_BALLOON]++;
            }
            
            if (itemSel == ITEM_CANNED_FISH)
            {
                scrSfx(o21_Game.soundEatFish, 60);
                items[itemSel]--;
                itemSel = 0;
                
                for (var i = 0; i < 360; i += 60)
                {
                    var star = scrFX(s21_Star, 0.1, x, y);
                    
                    with (star)
                    {
                        direction = i;
                        speed = 0.5;
                    }
                }
                
                flapDelta += min(MAX_FLAP_ENERGY, MAX_FLAP_ENERGY - flapEnergy);
                flapEnergy += MAX_FLAP_ENERGY;
                
                if (flapEnergy > MAX_FLAP_ENERGY)
                    flapEnergy = MAX_FLAP_ENERGY;
            }
            
            if (itemSel == ITEM_BALLOON)
                balloon = true;
            
            if (itemSel == ITEM_PROPELLER)
            {
                items[itemSel]--;
                itemSel = 0;
                state = FLYING;
                propellerTime = PROPELLER_TIME;
            }
            else if (itemSel == ITEM_BINOCULARS)
            {
                items[itemSel]--;
                itemSel = 0;
                o21_Game.searching = true;
                state = SEARCHING;
                searchStartX = x;
            }
        }
    }
    else if (fire1pressed && itemSel != 0 && state != CHARGING && (!balloon || onGround))
    {
        scrSfx(o21_Game.soundItemUnequip, 40);
        state = RESTING;
        
        if (balloon)
            scrFX(s21_CloudPuff, 0.2, x, y - 16);
        else
            scrFX(s21_CloudPuff, 0.2, aimerID.x, aimerID.y);
        
        balloon = false;
        itemSel = 0;
    }
    else if (!onGround && state == ITEM_SELECT)
    {
        state = RESTING;
        itemSel = 0;
        selectTimer = 0;
    }
    else if (fire1pressed && state == CHARGING)
    {
        state = RESTING;
        jumpStrength = 0;
    }
    else if (fire2released && state == CHARGING)
    {
        if (itemSel == ITEM_BEACH_BALL)
        {
            scrSfx(o21_Game.soundThrowBall, 50);
            launchVX = camera_get_view_x(view_get_camera(0));
            launchVY = camera_get_view_y(view_get_camera(0));
            items[itemSel]--;
            itemSel = 0;
            
            with (o21_Beachball)
                instance_destroy();
            
            var ball = instance_create(x, y, o21_Beachball);
            
            with (ball)
            {
                faceDirection = other.faceDirection;
                aimerAngle = other.aimerAngle;
                jumpStrength = other.jumpStrength;
                scrJPlat_Accelerate(id, jumpStrength * dcos(aimerAngle), -jumpStrength * dsin(aimerAngle), 1, 1);
            }
            
            ballGuide = jumpStrength;
            jumpStrength = 0;
            state = RESTING;
            disableWaldorf = true;
            holdSprite = sprite_index;
            holdFrame = FRAME_WALK1;
            holdFace = faceDirection;
            holdX = x;
            holdY = y;
            x = -100;
            y = -100;
        }
        else
        {
            scrSfx(o21_Game.soundJump, 50);
            scrJPlat_Accelerate(id, jumpStrength * dcos(aimerAngle), -jumpStrength * dsin(aimerAngle), 1, 1);
            state = JUMPING;
            ballGuide = -1;
        }
    }
    else if (fire2pressed && onGround && state == RESTING)
    {
        if (itemSel == 0 || itemSel == ITEM_BALLOON)
            scrSfx(o21_Game.soundChargeUp, 45);
        else if (itemSel == ITEM_BEACH_BALL)
            scrSfx(o21_Game.soundChargeBall, 45);
        
        state = CHARGING;
        jumpStrength = MIN_JUMP_STRENGTH;
        
        if (itemSel == ITEM_HARPOON)
        {
            scrSfx(o21_Game.soundHarpoon, 50);
            items[itemSel]--;
            itemSel = 0;
            jumpStrength = 0;
            state = HARPOONING;
            harpoonState = 0;
            harpoonX = x + (8 * dcos(aimerAngle));
            harpoonY = y - (8 * dsin(aimerAngle));
            harpoonAngle = aimerAngle;
            deltaX = 0;
        }
    }
    else if (fire2 && onGround && state == CHARGING && !fire1)
    {
        jumpStrength += JUMP_STRENGTH_DELTA;
        
        if (jumpStrength > MAX_JUMP_STRENGTH)
            jumpStrength = MAX_JUMP_STRENGTH;
    }
    else if (fire2 && !onGround && flapEnergy)
    {
        if (state != FLAPPING && o21_Game.numPlayers == 1)
            scrSfx(o21_Game.soundFlap, 55, false, false);
        
        flapEnergy -= FLAP_COST;
        
        if (flapEnergy <= FLAP_COST)
        {
            scrSfx(o21_Game.soundNoFuel, 70);
            xShake = 5;
            flapEnergy = 0;
        }
        
        state = FLAPPING;
        
        if (deltaY < STRONG_FLAP_THRESHOLD)
            scrJPlat_Accelerate(id, 0, -FLAP_STRENGTH, 1, 1);
        else
            scrJPlat_Accelerate(id, 0, -1.5 * FLAP_STRENGTH, 1, 1);
        
        if (holdLeft)
        {
            scrJPlat_Accelerate(id, -0.04, 0, 1, 1);
            faceDirection = LEFT;
            
            if (aimerAngle < 90)
                aimerAngle = 180 - aimerAngle;
        }
        else if (holdRight)
        {
            scrJPlat_Accelerate(id, 0.04, 0, 1, 1);
            faceDirection = RIGHT;
            
            if (aimerAngle > 90)
                aimerAngle = 180 - aimerAngle;
        }
    }
    else if (balloon && !onGround && (holdLeft || holdRight))
    {
        state = JUMPING;
        
        if (holdLeft)
        {
            scrJPlat_Accelerate(id, -0.04, 0, 1, 1);
            faceDirection = LEFT;
        }
        else if (holdRight)
        {
            scrJPlat_Accelerate(id, 0.04, 0, 1, 1);
            faceDirection = RIGHT;
        }
    }
    else if ((state == JUMPING || state == FLAPPING) && onGround)
    {
        state = RESTING;
        
        if (o21_Game.numPlayers == 1)
        {
            if (deltaX > SKID_LIMIT)
                deltaX = SKID_LIMIT;
            else if (deltaX < -SKID_LIMIT)
                deltaX = -SKID_LIMIT;
        }
    }
    else if (!onGround)
    {
        state = JUMPING;
        jumpStrength = 0;
    }
    
    if (windOffTimer)
        windOffTimer--;
    
    if (!windOffTimer && o21_Game.windDirection != 0 && !onGround)
        scrJPlat_Accelerate(id, o21_Game.WIND_STRENGTH, 0, o21_Game.windDirection, 1);
    
    if (deltaX > SPEED_LIMIT)
        deltaX = SPEED_LIMIT;
    else if (deltaX < -SPEED_LIMIT)
        deltaX = -SPEED_LIMIT;
    
    if (deltaY < (-MAX_JUMP_STRENGTH - 1))
        deltaY = -MAX_JUMP_STRENGTH - 1;
    
    if (o21_Game.numPlayers == 2)
    {
        if (onGround && abs(deltaX) <= MOVE_MAX_SPEED)
        {
            flapEnergy += ((PFG_SLOPE * flapEnergy) + PFG_Y_INT);
            
            if (flapEnergy > MAX_FLAP_ENERGY)
                flapEnergy = MAX_FLAP_ENERGY;
        }
        
        if (aX > 392 && deltaX > 0)
        {
            aX = -8;
            x = aX;
            scrJPlat_ObjectExitWall(id, true);
        }
        
        if (aX < -8 && deltaX < 0)
        {
            aX = 392;
            x = aX;
            scrJPlat_ObjectExitWall(id, true);
        }
    }
}

if (verify(bounceID) && (abs(bounceX) + abs(bounceY)) >= 1)
{
    scrSfx(o21_Game.soundBump, 70);
    scrFX(s21_Pow, 0.5, round((x + bounceID.x) / 2), round((y + bounceID.y) / 2));
    scrFFrame(8);
}

eating = false;

if (!onGround || ((onGround && deltaX == 0) && state != CHARGING))
{
    with (o21__FloatingObj)
    {
        var dir = point_direction(x, y, other.x, other.y - 4);
        
        if (collision_rectangle(other.bbox_left - 32, other.bbox_top - 32, other.bbox_right + 32, other.bbox_bottom + 32, self, 0, 0))
        {
            if (o21_Game.numPlayers == 1)
            {
                direction = dir;
                speed += 0.1;
                startY = y;
                degreePos = 0;
            }
            
            if (object_index == o21_Fish)
                other.eating = true;
        }
        else
        {
            speed = 0;
        }
    }
}

var fish = collision_rectangle(bbox_left, bbox_top - 8, bbox_right, bbox_bottom, o21_Fish, 0, 1);

if (verify(fish))
{
    scrSfx(o21_Game.soundEatFish, 61);
    var star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 0;
        speed = 0.5;
    }
    
    star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 120;
        speed = 0.5;
    }
    
    star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 240;
        speed = 0.5;
    }
    
    flapDelta += min(100, MAX_FLAP_ENERGY - flapEnergy);
    flapEnergy += 100;
    
    if (flapEnergy > MAX_FLAP_ENERGY)
        flapEnergy = MAX_FLAP_ENERGY;
    
    with (fish)
        instance_destroy();
}

var shell = instance_place(x, y, o21_Shell);

if (verify(shell))
{
    scrSfx(o21_Game.soundCollectShell, 60);
    var star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 0;
        speed = 0.5;
    }
    
    star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 120;
        speed = 0.5;
    }
    
    star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 240;
        speed = 0.5;
    }
    
    o21_Game.shells++;
    o21_Game.targetShells++;
    
    with (shell)
        instance_destroy();
}

shell = instance_place(x, y, o21_ShellBig);

if (verify(shell))
{
    scrSfx(o21_Game.soundCollectShell, 60);
    var star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 0;
        speed = 0.5;
    }
    
    star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 120;
        speed = 0.5;
    }
    
    star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 240;
        speed = 0.5;
    }
    
    o21_Game.shells++;
    o21_Game.targetShells++;
    o21_Game.targetShells += 3;
    
    with (shell)
        instance_destroy();
}

shell = instance_place(x, y - 1, o21_FallingShell);

if (verify(shell))
{
    scrSfx(o21_Game.soundCollectShell, 60);
    var star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 0;
        speed = 0.5;
    }
    
    star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 120;
        speed = 0.5;
    }
    
    star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 240;
        speed = 0.5;
    }
    
    o21_Game.shells++;
    o21_Game.targetShells++;
    o21_Game.targetShells += 2;
    
    with (shell)
        instance_destroy();
}

var key = instance_place(x, y, o21_Key);

if (verify(key))
{
    scrSfx(o21_Game.soundCollectKey, 62);
    var star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 0;
        speed = 0.5;
    }
    
    star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 120;
        speed = 0.5;
    }
    
    star = scrFX(s21_Star, 0.2, x, y);
    
    with (star)
    {
        direction = 240;
        speed = 0.5;
    }
    
    keys++;
    
    with (key)
        instance_destroy();
}

var _poiList = ds_list_create();
instance_place_list(x, y, o21__POI, _poiList, true);
var POI = ds_list_find_value(_poiList, 0);

if (verify(POI) && !POI.active)
    POI = ds_list_find_value(_poiList, 1);

ds_list_destroy(_poiList);

if (verify(POI) && abs(deltaX) <= MOVE_MAX_SPEED && bounceX == 0)
{
    if (onGround && state == RESTING)
    {
        if (POI.active)
        {
            if (POI.object_index == o21_Lighthouse)
            {
                scrSfx(o21_Game.soundLighthouseBird, 65);
                
                with (POI.puffin)
                    state = LEAVING;
                
                with (POI)
                    active = false;
                
                puffinCount++;
                puffinsReleased++;
                
                if (puffinCount > 6)
                    puffinCount = 6;
                
                scrSaveGame(0);
                var plat = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o21_Platform, 0, 1);
                
                if (!verify(plat))
                    plat = collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o21_Block, 0, 1);
                
                if (verify(plat))
                    lastPlat = plat;
            }
            else if (POI.object_index == o21_Weathervane)
            {
                scrSfx(o21_Game.soundWeathervaneSpin, 65);
                POI.active = false;
                POI.spinning = true;
            }
            else if (POI.object_index == o21_TreasureChest && keys > 0)
            {
                scrSfx(o21_Game.soundUnlock, 20);
                keys--;
                POI.active = false;
                POI.image_index = 1;
                scrFFrame(4);
                o21_Game.targetShells += 10;
                chestsOpened++;
                scrSaveGame(0);
            }
            else if (POI.object_index == o21_Provisions)
            {
                penguin = collision_rectangle(x + 32, y - 8, x + 64, y + 8, o21_Penguin, false, false);
                
                if (verify(penguin))
                {
                    scrSfx(o21_Game.soundText, 65, true);
                    POI.active = false;
                    state = SHOPPING;
                    buyPos = 2;
                    provisions = POI;
                    shopPause = true;
                    scrMessageSet(scrString("shop_greeting"));
                    var reps = 0;
                    
                    do
                    {
                        reps++;
                        
                        if (o21_Game.shells < 5)
                            shopItem[0] = scrIRandomRange(1, 6);
                        else
                            shopItem[0] = scrChoose(ITEM_HARPOON, ITEM_BALLOON, ITEM_PROPELLER, ITEM_CANNED_FISH);
                        
                        do
                            shopItem[1] = scrIRandomRange(1, 6);
                        until (shopItem[1] != shopItem[0]);
                    }
                    until ((o21_Game.shells >= itemCost[shopItem[0]] && o21_Game.shells >= itemCost[shopItem[1]]) || reps >= 50);
                    
                    if (reps >= 50)
                    {
                        shopItem[0] = ITEM_BEACH_BALL;
                        shopItem[1] = scrIRandomRange(2, 6);
                    }
                }
            }
            else if (POI.object_index == o21_Sign)
            {
                scrSfx(o21_Game.soundText, 65, true);
                POI.active = false;
                state = READING;
                
                if (POI.meta)
                {
                    scrMessageSet(scrStringManual("game_meta_message_21", 0));
                    scrMessageInsertBreaks(160);
                }
                else
                {
                    if (o21_Game.signIndex >= array_length(o21_Game.signText))
                        o21_Game.signIndex = 0;
                    
                    scrMessageSet(o21_Game.signText[o21_Game.signIndex]);
                    scrMessageInsertBreaks(160);
                    o21_Game.signIndex++;
                    
                    if (o21_Game.signIndex >= array_length(o21_Game.signText))
                        o21_Game.signIndex = 0;
                    
                    with (o21_Game)
                        signCount = min(signCount + 1, NUM_SIGNS);
                }
            }
            else if (POI.object_index == o21_Exit)
            {
                scrSfx(o21_Game.soundDoor, 80);
                muteBGM();
                
                with (o21_Game)
                {
                    futureState = STATE_FINAL_ROOM;
                    percent = 99;
                    targetPercent = 99;
                }
            }
        }
    }
}

if (y > o21_Game.LEVEL_BOTTOM && state != RESCUED)
{
    if (puffinCount && verify(lastPlat) && o21_Game.state == o21_Game.STATE_PLAY)
    {
        scrSfx(o21_Game.soundLighthouseBird, 65);
        puffin = instance_create(x, y, o21_Puffin);
        
        with (puffin)
        {
            state = RESCUING;
            targetPlat = other.lastPlat;
            walrus = other.id;
        }
        
        state = RESCUED;
    }
    else
    {
        with (o21_Game)
        {
            if (numPlayers == 1)
            {
                scrSfx(o21_Game.soundDie, 80);
                muteBGM();
                futureState = STATE_JOURNEY_OVER;
                endCondition = LOSS;
            }
            else if (numPlayers == 2 && !endCondition)
            {
                scrSfx(o21_Game.soundDie, 80);
                muteBGM();
                futureState = STATE_BATTLE_OVER;
                
                if (other.controller == 0)
                    endCondition = P2_WIN;
                else
                    endCondition = P1_WIN;
            }
        }
        
        instance_destroy();
    }
}

if (state == SHOPPING)
    global.solutionState = true;
else
    global.solutionState = false;

enum e__VW
{
    XView,
    YView,
    WView,
    HView,
    Angle,
    HBorder,
    VBorder,
    HSpeed,
    VSpeed,
    Object,
    Visible,
    XPort,
    YPort,
    WPort,
    HPort,
    Camera,
    SurfaceID
}
