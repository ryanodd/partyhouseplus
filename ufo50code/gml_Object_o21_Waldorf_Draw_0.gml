if (!verify(o21_Game))
    exit;

var xoff = 0;

if (xShake)
    xoff = scrChoose(-1, 1);

if (state == HARPOONING)
{
    for (var i = 0; i < 16; i++)
        draw_sprite(s21_HarpoonRope, 0, x + round((i / 16) * (harpoonX - x)), y + round((i / 16) * (harpoonY - y)));
    
    if (harpoonAngle < 0)
        harpoonAngle += 360;
    
    draw_sprite(s21_Harpoon, round(harpoonAngle / 45), harpoonX, harpoonY);
}

if (!disableWaldorf)
    draw_sprite_ext(sprite_index, image_index, x + xoff, y, faceDirection, 1, 0, c_white, 1);
else
    draw_sprite_ext(holdSprite, holdFrame, holdX + xoff, holdY, holdFace, 1, 0, c_white, 1);

if (itemSel == ITEM_BALLOON)
    draw_sprite_ext(sprite_index, FRAME_BALLOON_COLLAR, x, y, faceDirection, 1, 0, c_white, 1);

if (balloon)
{
    if (!onGround && (holdRight || holdLeft))
        draw_sprite_ext(sprite_index, FRAME_BALLOON_MOVE, x, y, faceDirection, 1, 0, c_white, 1);
    else
        draw_sprite_ext(sprite_index, FRAME_BALLOON, x, y, faceDirection, 1, 0, c_white, 1);
}

if (state == SEARCHING)
    draw_sprite_ext(sprite_index, FRAME_BINOCULARS2, x, y, faceDirection, 1, 0, c_white, 1);
else if (itemSel == ITEM_BINOCULARS)
    draw_sprite_ext(sprite_index, FRAME_BINOCULARS1, x, y, faceDirection, 1, 0, c_white, 1);

if (itemSel == ITEM_BEACH_BALL)
{
    var frame;
    
    if (image_index == FRAME_WALK1)
        frame = FRAME_SHADES_WALK1;
    else if (image_index == FRAME_WALK2)
        frame = FRAME_SHADES_WALK2;
    else if (image_index == FRAME_WALK3)
        frame = FRAME_SHADES_WALK3;
    else if (image_index == FRAME_TURN1)
        frame = FRAME_SHADES2;
    else
        frame = FRAME_SHADES1;
    
    if (!disableWaldorf)
        draw_sprite_ext(sprite_index, frame, x, y, faceDirection, 1, 0, c_white, 1);
    else
        draw_sprite_ext(holdSprite, FRAME_SHADES_WALK1, holdX, holdY, holdFace, 1, 0, c_white, 1);
}

if (itemSel == ITEM_HARPOON || state == HARPOONING)
    draw_sprite_ext(sprite_index, FRAME_HARPOON, x, y, faceDirection, 1, 0, c_white, 1);

if (itemSel == ITEM_PROPELLER)
    draw_sprite_ext(sprite_index, FRAME_PROPELLER_COLLAR, x, y, faceDirection, 1, 0, c_white, 1);

if (state == FLYING)
{
    if (propellerTime < PROPELLER_TIME)
        draw_sprite_ext(sprite_index, FRAME_PROPELLER1 + (floor(animationTimer / 4) % 2), x, y, faceDirection, 1, 0, c_white, 1);
    else
        draw_sprite_ext(sprite_index, FRAME_PROPELLER1, x, y, faceDirection, 1, 0, c_white, 1);
    
    if (propellerTime < PROPELLER_TIME)
    {
        draw_set_color(c_black);
        draw_rectangle(x - 16, y + 24, x + 15, y + 31, false);
        scrDrawVarBar(x - 15, y + 25, x + 14, y + 30, false, propellerTime, PROPELLER_TIME, global.palette[11], -1);
    }
}

if (state == CHARGING)
{
    draw_set_color(c_black);
    draw_rectangle(x - 16, y + 16, x + 15, y + 23, false);
    var barColor = global.palette[14];
    
    if (itemSel == ITEM_BEACH_BALL)
        barColor = global.palette[9];
    
    scrDrawVarBar(x - 15, y + 17, x + 14, y + 22, false, jumpStrength - MIN_JUMP_STRENGTH, MAX_JUMP_STRENGTH - MIN_JUMP_STRENGTH, barColor, -1);
    
    if (ballGuide > -1)
    {
        draw_set_color(global.palette[9]);
        var barPos = ((((x + 14) - (x - 15)) * (ballGuide - MIN_JUMP_STRENGTH)) / (MAX_JUMP_STRENGTH - MIN_JUMP_STRENGTH)) + (x - 15);
        barPos = round(barPos);
        draw_line(barPos, y + 16, barPos, y + 23);
    }
}

if ((state == FLAPPING && fire2) || (flapDelta && state != CHARGING && state != FLYING))
{
    draw_set_color(c_black);
    draw_rectangle(x - 16, y + 24, x + 15, y + 31, false);
    scrDrawVarBar(x - 15, y + 25, x + 14, y + 30, false, flapEnergy, MAX_FLAP_ENERGY, global.palette[18], -1);
    scrDrawVarBar(x - 15, y + 25, x + 14, y + 30, false, flapEnergy - flapDelta, MAX_FLAP_ENERGY, global.palette[2], -1);
}

if (itemSel == ITEM_CANNED_FISH)
{
    draw_set_color(c_black);
    draw_rectangle(x - 16, y + 24, x + 15, y + 31, false);
    scrDrawVarBar(x - 15, y + 25, x + 14, y + 30, false, MAX_FLAP_ENERGY, MAX_FLAP_ENERGY, global.palette[18], -1);
    scrDrawVarBar(x - 15, y + 25, x + 14, y + 30, false, flapEnergy, MAX_FLAP_ENERGY, global.palette[2], -1);
}

if (curious)
{
    if (image_index == FRAME_SIT || image_index == FRAME_TURN2)
        draw_sprite_ext(s21_Curious, 0, x, y, faceDirection, 1, 0, c_white, 1);
    else if (image_index == FRAME_TURN1)
        draw_sprite_ext(s21_Curious, 1, x, y, faceDirection, 1, 0, c_white, 1);
}

if (eating)
    draw_sprite_ext(sprite_index, FRAME_EAT, x, y, faceDirection, 1, 0, c_white, 1);

if (state == ITEM_SELECT)
{
    var itemTypeCount = 0;
    
    for (var i = 0; i < NUM_ITEMS; i++)
    {
        if (items[i])
            itemTypeCount++;
    }
    
    var drawX = x - (itemTypeCount * 8);
    
    if (carrierX == 0)
        drawX = scrQuantize(drawX, 8);
    
    for (var i = 0; i < NUM_ITEMS; i++)
    {
        if (items[i])
        {
            if (i == itemSel && (floor(selectTimer / 8) % 2) == 1)
                draw_sprite(s21_Items, (3 * i) + 2, drawX, y - 40);
            else if (i == itemSel)
                draw_sprite(s21_Items, 3 * i, drawX, y - 40);
            else
                draw_sprite(s21_Items, (3 * i) + 1, drawX, y - 40);
            
            draw_set_color(c_white);
            scrSetFont(o21_Game.fontDefault);
            
            if (i != 0)
            {
                if (items[i] > 9)
                    draw_text(drawX, y - 24, string(items[i]));
                else if (items[i] > 0)
                    draw_text(drawX, y - 24, " " + string(items[i]));
            }
            
            drawX += 16;
        }
    }
}

if (state == SHOPPING)
{
    var shopX = camera_get_view_x(view_get_camera(0)) + 96;
    var shopY = camera_get_view_y(view_get_camera(0)) + 8;
    draw_sprite(s21_ShopWindow, 0, shopX, shopY);
    scrSetFont(o21_Game.fontDefault);
    draw_set_color(global.palette[14]);
    draw_text_ext(shopX + 16, shopY + 8, scrMessageWrite(2), 8, 160);
    
    if (!shopPause)
    {
        draw_set_color(c_white);
        
        for (var i = 0; i < 2; i++)
        {
            if (shopFlash[i])
            {
                shopFlash[i]--;
                draw_sprite_part(s21_Items, (shopItem[i] * 3) + 2, 0, 0, 16, 16, shopX + 24, shopY + 32 + (24 * i));
            }
            else if (o21_Game.targetShells >= itemCost[shopItem[i]])
            {
                draw_sprite_part(s21_Items, shopItem[i] * 3, 0, 0, 16, 16, shopX + 24, shopY + 32 + (24 * i));
            }
            else
            {
                draw_sprite_part(s21_Items, (shopItem[i] * 3) + 1, 0, 0, 16, 16, shopX + 24, shopY + 32 + (24 * i));
            }
            
            draw_text(shopX + 48, shopY + 40 + (24 * i), itemName[shopItem[i]]);
            draw_text(shopX + 160, shopY + 40 + (24 * i), itemCost[shopItem[i]]);
            draw_sprite(s21_ShopWindow, 2, shopX + 168, shopY + 40 + (24 * i));
        }
        
        scrStringDrawExt(shopX + 24, shopY + 80, "shop_exit_1", 0, 13, 0);
        
        if (o21_Game.flicker8 && !shopFlash[0] && !shopFlash[1])
        {
            var drawSelY;
            
            if (buyPos == 0)
                drawSelY = shopY + 40;
            else if (buyPos == 1)
                drawSelY = shopY + 64;
            else
                drawSelY = shopY + 80;
            
            draw_sprite(s21_ShopWindow, 1, shopX + 16, drawSelY);
        }
        
        if (shopFlash[0] || shopFlash[1])
        {
            if (buyPos < array_length(shopItem) && shopItem[buyPos] < array_length(items))
                draw_text_bg(shopX + 24, shopY + 40 + (24 * buyPos), string_format(items[shopItem[buyPos]], 2, 0), 0, 8, 8, true);
        }
    }
}

if (state == READING)
{
    var signX = camera_get_view_x(view_get_camera(0)) + 96;
    var signY = camera_get_view_y(view_get_camera(0)) + 8;
    draw_sprite(s21_SignWindow, 0, signX, signY);
    scrSetFont(o21_Game.fontDefault);
    draw_set_color(c_white);
    draw_text_ext(signX + 16, signY + 8, scrMessageWrite(2), 16, 160);
}
