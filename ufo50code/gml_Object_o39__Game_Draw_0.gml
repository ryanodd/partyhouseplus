if (!verify(oGame))
    exit;

if (currRoom == ROOM_CHILDRENS || currRoom == ROOM_HALLWAY_UPPER || currRoom == ROOM_PLAYROOM || currRoom == ROOM_BATHROOM_UPPER || currRoom == ROOM_LOUNGE)
{
    if (instance_exists(o39__Cursor))
    {
        var _drawDark = true;
        var darkX = o39__Cursor.x - (o39__Cursor.x % 16);
        var darkY = o39__Cursor.y - (o39__Cursor.y % 16);
        
        if (instance_exists(o39_aStatic2) && o39_aStatic2.visible == true)
            _drawDark = false;
        
        if (state == STATE_TENSION_TRANSITION || state == STATE_TENSION_GAME || state == STATE_TENSION_GAME2 || state == STATE_TENSION_GAME3)
            _drawDark = false;
        
        if (_drawDark)
        {
            draw_sprite(s39_Darkness, 0, darkX, darkY);
            
            if (o39__Cursor.x > (camera_get_view_x(view_get_camera(0)) + 192))
                draw_sprite(s39_DarkBlack, 0, darkX - 384, darkY);
            else if (o39__Cursor.x < (camera_get_view_x(view_get_camera(0)) + 192))
                draw_sprite(s39_DarkBlack, 0, darkX + 384, darkY);
            
            if (o39__Cursor.y > (camera_get_view_y(view_get_camera(0)) + 108))
            {
                draw_sprite(s39_DarkBlack, 0, darkX - 384, darkY - 224);
                draw_sprite(s39_DarkBlack, 0, darkX, darkY - 224);
                draw_sprite(s39_DarkBlack, 0, darkX + 384, darkY - 224);
            }
            else if (o39__Cursor.y < (camera_get_view_y(view_get_camera(0)) + 108))
            {
                draw_sprite(s39_DarkBlack, 0, darkX - 384, darkY + 224);
                draw_sprite(s39_DarkBlack, 0, darkX, darkY + 224);
                draw_sprite(s39_DarkBlack, 0, darkX + 384, darkY + 224);
            }
        }
    }
}

scrSetFont(global.fontHandwriting);

if (state != STATE_INTRO && state != STATE_WARNING && currRoom < 35)
    draw_sprite(s39_Frame, 0, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)));

if (state == STATE_TENSION_GAME)
{
}
else if (currRoom == ROOM_JOURNAL)
{
    draw_set_colour(c_black);
    scr39_DrawJournalText(currJournal);
    
    if (debugToggle == 1 || debugToggle == 2)
    {
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), "STATE: " + string(state) + ", CURR ROOM: " + string(currRoom) + ", PREV ROOM:  " + string(lastRoom));
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 16, "KMEET: " + string(killerMeet) + ", KTIME: " + string(killerTime) + ", KCOUNT: " + string(killerCount));
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 32, "DEATHS: " + string(deaths) + ", ESCAPES: " + string(escapes) + ", INSANITY: " + string(insanity));
    }
    
    draw_set_colour(c_white);
}
else if (state == STATE_NORMAL || state == STATE_TEXT_USE_ITEM_ON)
{
    if (dontDrawInventory)
    {
        dontDrawInventory = false;
        exit;
    }
    
    if (oGame.fadeIn || oGame.fadeOut)
        exit;
    
    invx = camera_get_view_x(view_get_camera(0)) + 40;
    invy = camera_get_view_y(view_get_camera(0)) + 152;
    
    if (invDispJournalEntries)
    {
        draw_sprite(s39_InvArrows, arrState, invx - 24, invy);
        
        for (i = 0; i < 6; i++)
        {
            j = invDispStart + i;
            var itemID = scr39_ItemGetID(invJournal[j]);
            
            if (itemID > -1)
                draw_sprite(s39_InvItems, itemID, invx + (i * 48), invy);
            else
                draw_sprite(s39_InvSlot, 0, invx + (i * 48), invy);
        }
    }
    else
    {
        draw_sprite(s39_InvArrows, arrState, invx - 24, invy);
        
        for (i = 0; i < 6; i++)
        {
            j = invDispStart + i;
            var dispItem = true;
            
            if (j == invNewestSlotFilled && newItemBlinkToggle)
                dispItem = false;
            
            if (dispItem)
            {
                var itemID = scr39_ItemGetID(inv[j]);
                
                if (itemID > -1)
                    draw_sprite(s39_InvItems, itemID, invx + (i * 48), invy);
                else
                    draw_sprite(s39_InvSlot, 0, invx + (i * 48), invy);
            }
        }
    }
    
    if (global.language == global.LANG_JAPANESE)
        draw_sprite(s39_MapJP, currRoom, invx + 288, invy);
    else
        draw_sprite(s39_Map, currRoom, invx + 288, invy);
    
    if (currRoom == ROOM_STARTING)
    {
        if (lastRoom == ROOM_HALLWAY)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 24, invy + 22);
    }
    else if (currRoom == ROOM_HALLWAY)
    {
        if (lastRoom == ROOM_STARTING)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 23, invy + 52);
        else if (lastRoom == ROOM_LIVING_ROOM)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 12, invy + 46);
        else if (lastRoom == ROOM_BATHROOM)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 30, invy + 36);
        else if (lastRoom == ROOM_FOYER)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 12, invy + 24);
        else if (lastRoom == ROOM_BEDROOM)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 30, invy + 24);
        else if (lastRoom == ROOM_HALLWAY_UPPER)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 23, invy + 20);
        else if (lastRoom == ROOM_BASEMENT)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 30, invy + 48);
    }
    else if (currRoom == ROOM_LIVING_ROOM)
    {
        if (lastRoom == ROOM_HALLWAY)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 38, invy + 26);
        else if (lastRoom == ROOM_FOYER)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 15, invy + 16);
        else if (lastRoom == ROOM_SUN_ROOM)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 15, invy + 38);
    }
    else if (currRoom == ROOM_FOYER)
    {
        if (lastRoom == ROOM_HALLWAY_UPPER)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 35, invy + 27);
        else if (lastRoom == ROOM_LIVING_ROOM)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 17, invy + 43);
        else if (lastRoom == ROOM_DINING_ROOM)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 17, invy + 8);
        else if (lastRoom == ROOM_LOUNGE)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 35, invy + 38);
        else if (lastRoom == ROOM_CHILDRENS)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 35, invy + 13);
        else if (lastRoom == ROOM_FRONT_ENTRANCE)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 3, invy + 27);
    }
    else if (currRoom == ROOM_SUN_ROOM)
    {
        if (lastRoom == ROOM_LIVING_ROOM)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 15, invy + 18);
        else if (lastRoom == ROOM_GARDEN)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 28, invy + 37);
    }
    else if (currRoom == ROOM_DINING_ROOM)
    {
        if (lastRoom == ROOM_FOYER)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 15, invy + 37);
        else if (lastRoom == ROOM_KITCHEN)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 38, invy + 26);
    }
    else if (currRoom == ROOM_KITCHEN)
    {
        if (lastRoom == ROOM_DINING_ROOM)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 4, invy + 28);
        else if (lastRoom == ROOM_GARAGE)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 33, invy + 16);
        else if (lastRoom == ROOM_POOL)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 39, invy + 32);
    }
    else if (currRoom == ROOM_GARAGE)
    {
        if (lastRoom == ROOM_KITCHEN)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 30, invy + 35);
        else if (lastRoom == ROOM_FRONT_ENTRANCE)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 11, invy + 28);
    }
    else if (currRoom == ROOM_POOL)
    {
        if (lastRoom == ROOM_MAZE_ENTRANCE)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 23, invy + 42);
    }
    else if (currRoom == ROOM_MAZE_ENTRANCE)
    {
        if (lastRoom == ROOM_POOL)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 23, invy + 10);
        else if (lastRoom == ROOM_MAZE || lastRoom == ROOM_MAZE_CLEARING)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 35, invy + 25);
        else if (lastRoom == ROOM_BACKYARD)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 23, invy + 37);
    }
    else if (currRoom == ROOM_BACKYARD)
    {
        if (lastRoom == ROOM_MAZE_ENTRANCE)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 23, invy + 9);
        else if (lastRoom == ROOM_SHED)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 33, invy + 23);
        else if (lastRoom == ROOM_GARDEN)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 4, invy + 38);
    }
    else if (currRoom == ROOM_GARDEN)
    {
        if (lastRoom == ROOM_SUN_ROOM)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 25, invy + 17);
        else if (lastRoom == ROOM_BACKYARD)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 39, invy + 26);
        else if (lastRoom == ROOM_FRONT_ENTRANCE)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 4, invy + 38);
    }
    else if (currRoom == ROOM_FRONT_ENTRANCE)
    {
        if (lastRoom == ROOM_FOYER)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 43, invy + 26);
    }
    else if (currRoom == ROOM_CHILDRENS)
    {
        if (lastRoom == ROOM_FOYER)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 20, invy + 41);
        else if (lastRoom == ROOM_HALLWAY_UPPER)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 38, invy + 31);
    }
    else if (currRoom == ROOM_HALLWAY_UPPER)
    {
        if (lastRoom == ROOM_HALLWAY)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 23, invy + 21);
        else if (lastRoom == ROOM_FOYER)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 12, invy + 41);
        else if (lastRoom == ROOM_CHILDRENS)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 12, invy + 17);
        else if (lastRoom == ROOM_PLAYROOM)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 30, invy + 25);
        else if (lastRoom == ROOM_BATHROOM_UPPER)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 30, invy + 46);
        else if (lastRoom == ROOM_BEDROOM_UPPER)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 23, invy + 54);
        else if (lastRoom == ROOM_ATTIC)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 25, invy + 14);
    }
    else if (currRoom == ROOM_BATHROOM_UPPER)
    {
        if (lastRoom == ROOM_HALLWAY_UPPER)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 13, invy + 29);
        else if (lastRoom == ROOM_STUDY)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 26, invy + 40);
    }
    else if (currRoom == ROOM_LOUNGE)
    {
        if (lastRoom == ROOM_FOYER)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 19, invy + 17);
        else if (lastRoom == ROOM_BEDROOM_UPPER)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 32, invy + 33);
    }
    else if (currRoom == ROOM_BEDROOM_UPPER)
    {
        if (lastRoom == ROOM_HALLWAY_UPPER)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 28, invy + 17);
        else if (lastRoom == ROOM_LOUNGE)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 7, invy + 33);
        else if (lastRoom == ROOM_BALCONY)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 29, invy + 44);
        else if (lastRoom == ROOM_STUDY)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 35, invy + 28);
    }
    else if (currRoom == ROOM_STUDY)
    {
        if (lastRoom == ROOM_BATHROOM_UPPER)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 26, invy + 23);
        else if (lastRoom == ROOM_BEDROOM_UPPER)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 13, invy + 28);
    }
    else if (currRoom == ROOM_BASEMENT)
    {
        if (lastRoom == ROOM_HALLWAY)
            draw_sprite(s39_MapPrev, 0, invx + 288 + 19, invy + 23);
        else if (lastRoom == ROOM_FINAL)
            draw_sprite(s39_MapPrev, 1, invx + 288 + 30, invy + 32);
    }
    
    if (debugToggle == 1)
    {
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), "STATE:" + string(state) + ", CURR ROOM:" + string(currRoom) + ", PREV ROOM:" + string(lastRoom));
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 16, "KMEET:" + string(killerMeet) + ", KTIME:" + string(killerTime) + ", KCOUNT:" + string(killerCount));
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 32, "DEATHS:" + string(deaths) + ", ESCAPES:" + string(escapes) + ", INSANITY:" + string(insanity));
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 48, "BGM:" + string(bgmState) + ", ITEM%:" + string(itemsCollected));
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 64, "NUM: " + string(invNumItems) + ", NEWEST: " + string(invNewestSlotFilled) + ", LAST: " + string(invLastSlotFilled) + ", DISP: " + string(invDispStart));
    }
    else if (debugToggle == 2)
    {
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), string(invNumItems) + "-" + string(invDispStart) + "-" + string(invLastSlotFilled) + "," + string(arrState));
        
        for (i = 0; i < invSizeMax; i++)
            draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) + 8 + (8 * i), inv[i]);
    }
    else if (debugToggle == 3)
    {
        scrSetFont(global.fontKanji12);
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), "銭更ッなめ間海モレコ石浩低じのび適初れスぜ属成レ利応ミアカス火生おるぴぶ地続手ルど華89士ニアロワ長総競済たろやつ。");
        scrSetFont(global.fontHandwriting);
    }
}
else if (state == 6)
{
    if (global.language == global.LANG_JAPANESE)
    {
        scrSetFont(global.fontKanji12);
        draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 10, str1);
        draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12 + 14, str2);
        draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 14 + 28, str3);
        scrSetFont(global.fontHandwriting);
    }
    else
    {
        draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12, str1);
        draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12 + 16, str2);
        draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12 + 32, str3);
    }
    
    if (sel == 0)
        draw_sprite(s39_Pointer, 0, (camera_get_view_x(view_get_camera(0)) + 12 + 64) - 4, (((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12 + 16) - 2);
    else
        draw_sprite(s39_Pointer, 0, camera_get_view_x(view_get_camera(0)) + 12 + 64 + 128 + 12, (((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12 + 16) - 2);
}
else if (state == 100)
{
    draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12, str1);
    draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12 + 16, str2);
    draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12 + 32, str3);
}
else if (state == STATE_WARNING || currRoom == ROOM_WARNING)
{
    var _fontWidth = 8;
    
    if (global.language != global.LANG_JAPANESE)
    {
        scrSetFont(global.fontTall);
    }
    else
    {
        scrSetFont(global.fontKanji12);
        _fontWidth = 12;
    }
    
    draw_set_color(global.palette[9]);
    draw_text_centered(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 64, scrStringEven("warning_1", 2), _fontWidth);
    draw_set_color(c_white);
    draw_text_centered(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 96 + 16, scrStringEven("warning_2", 2), _fontWidth);
    draw_text_centered(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 96 + 16 + 16, scrStringEven("warning_3", 2), _fontWidth);
    scrSetFont(global.fontHandwriting);
}

if (state < 100)
{
}

if (state == STATE_TEXT || state == STATE_TEXT_USE_ITEM || state == STATE_TENSION_TRANSITION || state == STATE_TEXT_YESNO || state == STATE_AUDIO_STINGER_WAIT)
{
    if (oGame.fadeIn)
        exit;
    
    if (miscCount > 0)
        exit;
    
    if (currStr > 0)
    {
        if (currStr == 1)
            strPart1 = string_copy(str1, 1, strCount);
        else
            strPart1 = str1;
        
        if (currStr == 2)
            strPart2 = string_copy(str2, 1, strCount);
        else if (currStr > 2)
            strPart2 = str2;
        else
            strPart2 = "";
        
        if (currStr == 3)
            strPart3 = string_copy(str3, 1, strCount);
        else if (currStr > 3)
            strPart3 = str3;
        else
            strPart3 = "";
        
        if (global.language == global.LANG_JAPANESE)
        {
            scrSetFont(global.fontKanji12);
            draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 10, strPart1);
            draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12 + 14, strPart2);
            draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 14 + 28, strPart3);
            scrSetFont(global.fontHandwriting);
        }
        else
        {
            draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12, strPart1);
            draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12 + 16, strPart2);
            draw_text(camera_get_view_x(view_get_camera(0)) + 12, ((camera_get_view_y(view_get_camera(0)) + 216) - 64) + 12 + 32, strPart3);
        }
    }
    
    if (currStr > 3 && !instance_exists(o39_aKillerDie) && tStinger == -1)
        draw_sprite(sArrowMore, 0, camera_get_view_x(view_get_camera(0)) + 360, (camera_get_view_y(view_get_camera(0)) + 216) - 12);
    
    if (debugToggle == 1 || debugToggle == 2)
        draw_text(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), "STATE: " + string(state) + ", TSTINGER: " + string(tStinger));
}
