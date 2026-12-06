var viewx = camera_get_view_x(view_get_camera(0));
var viewy = camera_get_view_y(view_get_camera(0));

if (state == STATE_LEVEL_GEN)
{
    scrFillScreen(0);
    draw_set_color(c_white);
    scrSetFont(global.fontBlocky);
    var loadMessage = scrStringExt("loading_message", "*", 32, 0);
    
    for (var i = 1; i <= subState; i++)
        loadMessage += ".";
    
    loadMessage = string_even(loadMessage, 3);
    draw_text_centered(viewx + 192, viewy + 96, loadMessage, 8);
}

with (o48_Bait)
{
    if (steamed && !isFlickering)
        draw_sprite(s48_Bait, 2 + (floor(steamTimer / 12) % 2), x, y - 16);
}

if (state == STATE_INTRO || state == STATE_PLAY || state == STATE_SCROLL || state == STATE_MESSAGE || state == STATE_ENDING || state == STATE_GAME_OVER || state == STATE_DUNGEON_ENTER || state == STATE_DUNGEON_EXIT)
{
    with (o48_LogVertical)
    {
        if (!invisible && visible)
            draw_sprite(sprite_index, image_index + 1, x, y);
    }
    
    with (o48_LogVerticalObstacle)
    {
        if (!invisible && visible)
            draw_sprite(sprite_index, image_index + 1, x, y);
    }
    
    draw_set_color(c_white);
    scrSetFont(global.fontBlocky);
    draw_sprite(s48_HUD, 0, viewx, viewy);
    
    for (var i = 0; i < hpMax; i++)
        draw_sprite(s48_Health, 1, viewx + 320 + (8 * i), viewy + 160);
    
    for (var i = 0; i < hp; i++)
        draw_sprite(s48_Health, 0, viewx + 320 + (8 * i), viewy + 160);
    
    var seconds = true_round(timer / 60);
    var minutes = floor(seconds / 60);
    var hours = floor(minutes / 60);
    minutes -= (hours * 60);
    seconds -= (minutes * 60);
    seconds -= (hours * 60 * 60);
    draw_text(viewx + 320, viewy + 200, "0:00:00");
    draw_text_bg(viewx + 320, viewy + 200, string_format(hours, 1, 0) + ":" + string_format(minutes, 2, 0) + ":" + string_format(seconds, 2, 0), 0, 8, 8, true, false);
    
    for (var i = 0; i < PARTS_NEEDED; i++)
        draw_sprite(s48_Maps, 1, viewx + 320 + (16 * i), viewy + 176);
    
    for (var i = 0; i < parts; i++)
        draw_sprite(s48_Maps, 0, viewx + 320 + (16 * i), viewy + 176);
    
    for (var i = 0; i < NUM_ITEMS_CARRY; i++)
    {
        if ((floor(itemSwitchTimer / 8) % 2) == 1)
            draw_sprite(s48_ItemSwitch, 0, viewx + 328, viewy + 16);
        
        if (item[i] != -1)
        {
            if (i == 0)
                draw_sprite(s48_Item, item[i], viewx + 328, viewy + 16);
            else
                draw_sprite(s48_ItemInactive, item[i], viewx + 352, viewy + 16);
        }
    }
    
    for (var i = 0; i < NUM_RESOURCES; i++)
    {
        if (!resBlink[i])
            draw_sprite(s48_Resource, i, viewx + 328, viewy + 56 + (24 * i));
        else if (flicker8)
            draw_sprite(s48_Resource, i, viewx + 328, viewy + 56 + (24 * i));
        
        if (resources[i] == RESOURCE_MAX)
            draw_set_color(global.palette[13]);
        else
            draw_set_color(c_white);
        
        draw_text(viewx + 352, viewy + 64 + (24 * i), "00");
        draw_text_bg(viewx + 352, viewy + 64 + (24 * i), string_format(resources[i] - resDelta[i], 2, 0), 0, 8, 8, true, false);
    }
}

if (state == STATE_MESSAGE)
{
    var iconsHidden;
    
    if (messageLanguage == LANG_ALIEN && !translateOn)
    {
        scrSetFont(global.fontAlien);
        iconsHidden = true;
    }
    else
    {
        scrSetFont(global.fontBlocky);
        iconsHidden = false;
    }
    
    if (textMessageFull == scrStringManual("game_meta_message_48", 0))
        scrSetFont(global.fontAlien);
    
    var textLow = true;
    
    with (o48_Spaceman)
    {
        if ((y - 8) >= (viewy + 108))
            textLow = false;
    }
    
    var yHeight;
    
    if (messageChoice)
        yHeight = 80;
    else
        yHeight = 48;
    
    var yTop;
    
    if (!textLow)
        yTop = viewy + BORDER_TOP;
    else
        yTop = (viewy + 216) - BORDER_BOTTOM - yHeight;
    
    var yTopText;
    
    if (!textLow)
        yTopText = yTop;
    else
        yTopText = yTop + 8;
    
    var xWidth = 384 - BORDER_RIGHT - BORDER_LEFT - 17;
    var xLeft = viewx + BORDER_LEFT + 8;
    draw_set_color(c_black);
    draw_rectangle(xLeft, yTop, xLeft + xWidth, yTop + yHeight, false);
    var msg = scrMessageWrite(4);
    draw_set_color(c_white);
    draw_text_ext(xLeft + 8, yTopText, string(msg), 16, MESSAGE_LINE_LENGTH * 8);
    
    if (messageChoice && subState == 5 && verify(speaker))
    {
        if (speaker.giveAmount < 10)
            draw_text(xLeft + 88, yTopText + 40, string(speaker.giveAmount));
        else
            draw_text(xLeft + 80, yTopText + 40, string(speaker.giveAmount));
        
        if (!iconsHidden)
            draw_sprite(s48_Resource, speaker.giveResource, xLeft + 104, yTopText + 32);
        else
            draw_sprite(s48_Resource, 4, xLeft + 104, yTopText + 32);
        
        draw_text(xLeft + 176, yTopText + 40, string(speaker.getAmount));
        
        if (!iconsHidden)
        {
            if (speaker.role == FRIENDLY_TRADER)
                draw_sprite(s48_Resource, speaker.getResource, xLeft + 192, yTopText + 32);
            
            if (speaker.role == FRIENDLY_MERCHANT)
            {
                if (speaker.getResource != NUM_ITEMS)
                    draw_sprite(s48_Item, speaker.getResource, xLeft + 192, yTopText + 32);
                else
                    draw_sprite(s48_TreasureMap, 2, xLeft + 192, yTopText + 32);
            }
        }
        else
        {
            draw_sprite(s48_Resource, 4, xLeft + 192, yTopText + 32);
        }
        
        draw_text(xLeft + 144, yTopText + 40, "=");
        scrStringDraw(xLeft + 136, yTopText + 56, "yes");
        scrStringDraw(xLeft + 136, yTopText + 64, "no");
        draw_text(xLeft + 120, yTopText + 56 + (8 * messageY), ">");
    }
}

if (debugOn)
{
    scrFillScreen(0);
    scrSetFont(global.fontDefault);
    draw_set_color(c_white);
    
    for (i = 0; i < ATOM_COLS; i++)
        draw_text(viewx + 8 + (8 * i), viewy, string(i % 10));
    
    for (var j = 0; j < ATOM_ROWS; j++)
        draw_text(viewx, viewy + 8 + (8 * j), string(j % 10));
    
    for (i = 0; i < ATOM_COLS; i++)
    {
        for (var j = 0; j < ATOM_ROWS; j++)
        {
            if (verify(atoms[i][j]) && verify(theme[i][j]))
            {
                if (!atoms[i][j].hole)
                {
                    var t = theme[i][j].index;
                    draw_set_color(global.palette[2 + t]);
                    
                    if (i == pX && j == pY)
                        draw_text(viewx + 8 + (8 * i), viewy + 8 + (8 * j), "*");
                    else if (atoms[i][j].itemType != -1 || atoms[i][j].gateType != -1 || atoms[i][j].friendlyRole == FRIENDLY_MERCHANT)
                        draw_text(viewx + 8 + (8 * i), viewy + 8 + (8 * j), "X");
                    else if (i == DUNGEON_START_COL && (j == challengeRow0 || j == challengeRow1))
                        draw_text(viewx + 8 + (8 * i), viewy + 8 + (8 * j), "X");
                    else
                        draw_text(viewx + 8 + (8 * i), viewy + 8 + (8 * j), "O");
                }
            }
        }
    }
    
    draw_set_color(c_white);
    draw_text(viewx + 192, viewy, "ITEMS");
    
    for (i = 0; i < NUM_ITEMS; i++)
    {
        draw_set_color(c_white);
        
        if (dungeonItems[0] == i || dungeonItems[1] == i)
            draw_set_color(global.palette[2 + DUNGEON_THEME]);
        
        draw_text(viewx + 160, viewy + 8 + (8 * i), string_copy(ITEM_NAMES[i], 1, 6));
        
        for (var h = OVERWORLD_START_COL; h <= OVERWORLD_END_COL; h++)
        {
            for (var k = OVERWORLD_START_ROW; k <= OVERWORLD_END_ROW; k++)
            {
                if (atoms[h][k].itemType == i)
                    draw_text(viewx + 232, viewy + 8 + (8 * i), "(" + string(h) + ", " + string(k) + ")");
                
                if (atoms[h][k].friendlyRole == FRIENDLY_MERCHANT && atoms[h][k].friendlyGetResource == i)
                {
                    var res;
                    
                    if (atoms[h][k].friendlyGiveResource == 0)
                        res = "M";
                    
                    if (atoms[h][k].friendlyGiveResource == 1)
                        res = "W";
                    
                    if (atoms[h][k].friendlyGiveResource == 2)
                        res = "B";
                    
                    if (atoms[h][k].friendlyGiveResource == 3)
                        res = "Q";
                    
                    draw_text(viewx + 232, viewy + 8 + (8 * i), "(" + string(h) + ", " + string(k) + ") " + string(atoms[h][k].friendlyGiveAmount) + string(res));
                }
                
                if (atoms[h][k].gateType == GATE_TO_ITEM && itemGated == i)
                    draw_text(viewx + 232, viewy + 8 + (8 * i), "(" + string(h) + ", " + string(k) + ") " + "GATED");
                
                for (var g = 0; g < NUM_GATES; g++)
                {
                    if (gateItems[g] == i)
                        draw_text(viewx + 336, viewy + 8 + (8 * i), "KEY" + string(g));
                }
                
                if (obscureKey == i)
                    draw_text(viewx + 376, viewy + 8 + (8 * i), "?");
            }
        }
    }
    
    draw_set_color(c_white);
    draw_text(viewx + 192, viewy + 80, "RESOURCES");
    
    for (i = 0; i < NUM_RESOURCES; i++)
    {
        var res;
        
        if (i == 0)
            res = "M";
        
        if (i == 1)
            res = "W";
        
        if (i == 2)
            res = "B";
        
        if (i == 3)
            res = "Q";
        
        var rar;
        
        if (resRarity[i] == 0)
            rar = "COMMON";
        
        if (resRarity[i] == 1)
            rar = "UNCOMMON";
        
        if (resRarity[i] == 2)
            rar = "RARE";
        
        if (resRarity[i] == 3)
            rar = "EXTRA RARE";
        
        draw_text(viewx + 160, viewy + 88 + (8 * i), string(res) + ": " + string(rar));
        
        for (var itm = 0; itm < NUM_ITEMS; itm++)
        {
            res = itemAmmo[itm];
            
            if (res == i)
                draw_text(viewx + 280, viewy + 88 + (8 * i), string_copy(ITEM_NAMES[itm], 1, 6));
        }
    }
    
    draw_set_color(c_white);
    draw_text(viewx + 192, viewy + 128, "FRIENDLIES");
    var i = 0;
    
    for (var h = OVERWORLD_START_COL; h <= OVERWORLD_END_COL; h++)
    {
        for (var k = OVERWORLD_START_ROW; k <= OVERWORLD_END_ROW; k++)
        {
            if (atoms[h][k].friendlyRole == FRIENDLY_MERCHANT)
            {
                var giveRes;
                
                if (atoms[h][k].friendlyGiveResource == 0)
                    giveRes = "M";
                
                if (atoms[h][k].friendlyGiveResource == 1)
                    giveRes = "W";
                
                if (atoms[h][k].friendlyGiveResource == 2)
                    giveRes = "B";
                
                if (atoms[h][k].friendlyGiveResource == 3)
                    giveRes = "Q";
                
                draw_text(viewx + 160, viewy + 136 + (8 * i), "MERCHANT");
                draw_text(viewx + 232, viewy + 136 + (8 * i), "(" + string(h) + ", " + string(k) + ") " + string(atoms[h][k].friendlyGiveAmount) + giveRes + " > " + string_copy(ITEM_NAMES[atoms[h][k].friendlyGetResource], 1, 6));
                i++;
            }
            
            if (atoms[h][k].friendlyRole == FRIENDLY_TRADER)
            {
                var giveRes;
                
                if (atoms[h][k].friendlyGiveResource == 0)
                    giveRes = "M";
                
                if (atoms[h][k].friendlyGiveResource == 1)
                    giveRes = "W";
                
                if (atoms[h][k].friendlyGiveResource == 2)
                    giveRes = "B";
                
                if (atoms[h][k].friendlyGiveResource == 3)
                    giveRes = "Q";
                
                var getRes;
                
                if (atoms[h][k].friendlyGetResource == 0)
                    getRes = "M";
                
                if (atoms[h][k].friendlyGetResource == 1)
                    getRes = "W";
                
                if (atoms[h][k].friendlyGetResource == 2)
                    getRes = "B";
                
                if (atoms[h][k].friendlyGetResource == 3)
                    getRes = "Q";
                
                draw_text(viewx + 160, viewy + 136 + (8 * i), "TRADER");
                draw_text(viewx + 232, viewy + 136 + (8 * i), "(" + string(h) + ", " + string(k) + ") " + string(atoms[h][k].friendlyGiveAmount) + giveRes + " > " + string(atoms[h][k].friendlyGetAmount) + getRes);
                i++;
            }
            
            if (atoms[h][k].friendlyRole == FRIENDLY_CLUE_GIVER)
            {
                draw_text(viewx + 160, viewy + 136 + (8 * i), "CLUEGIVE");
                draw_text(viewx + 232, viewy + 136 + (8 * i), "(" + string(h) + ", " + string(k) + ") ");
                i++;
            }
        }
    }
    
    draw_set_color(c_white);
    draw_text(viewx + 40, viewy + 112, "GATES");
    
    for (i = 0; i < NUM_GATES; i++)
    {
        var gat;
        
        if (i == GATE_TO_MAP)
            gat = "MAP";
        
        if (i == GATE_TO_DUNGEON)
            gat = "DUN";
        
        if (i == GATE_TO_ITEM)
            gat = "ITEM";
        
        if (i == GATE_TO_RESOURCES)
            gat = "RES";
        
        draw_text(viewx, viewy + 120 + (8 * i), string(i) + ":" + gat);
        
        for (var h = OVERWORLD_START_COL; h <= OVERWORLD_END_COL; h++)
        {
            for (var k = OVERWORLD_START_ROW; k <= OVERWORLD_END_ROW; k++)
            {
                if (atoms[h][k].gateType == i)
                {
                    if (h == obscureH && k == obscureK)
                        draw_text(viewx + 64, viewy + 120 + (8 * i), "(" + string(h) + ", " + string(k) + ") ?");
                    else
                        draw_text(viewx + 64, viewy + 120 + (8 * i), "(" + string(h) + ", " + string(k) + ")");
                }
            }
        }
    }
    
    draw_set_color(c_white);
    draw_text(viewx + 40, viewy + 168, "ENEMIES");
    
    for (i = 0; i < NUM_ENEMIES; i++)
    {
        draw_sprite(enemyTypes[i].sprite_index, 0, viewx + (32 * i) + 16, viewy + 176 + 16);
        draw_text(viewx + (32 * i), viewy + 176, string(enemyTypes[i].behavior));
    }
}

if (state == STATE_SEED_SELECTION)
{
    scrFillScreen(0);
    scrFontDefault();
    draw_text_ce(192, 80, scrString("random_seed"), 4);
    scrSetFont(global.fontTall);
    
    for (var i = 0; i < 6; i++)
    {
        if (digitSel == i)
        {
            if ((floor(stateTimer / 12) % 2) == 0)
                draw_text(168 + (8 * i), 96, string(digit[i]));
        }
        else
        {
            draw_text(168 + (8 * i), 96, string(digit[i]));
        }
    }
}
