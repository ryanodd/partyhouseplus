scrFontDefault();

if (state == STATE_INTRO || state == STATE_CREDITS || tBlackScreen > 0)
{
    draw_clear_alpha(c_black, 1);
    
    if (state == STATE_CREDITS && substate == 4)
    {
        draw_set_color(c_white);
        scrSetFont(global.fontTall);
        draw_text_centered(192, 176, scrMessageWrite(16), 8);
    }
}

if (state == STATE_ENDING)
{
    if ((timer % 2) == 0)
    {
        draw_sprite(s04_MapSun, floor(timer / 8) % 3, 80, 8);
        draw_sprite_part(s04_MapRain, floor(timer / 8) % 3, 0, 0, 48, 19, 264, 8);
    }
}

if (state == STATE_MAP_SCREEN && tBlackScreen == 0)
{
    draw_sprite(s04_HUD, 0, 0, 192);
    
    if (substate == 1)
    {
        var nodeHere = instance_position(mapX, mapY, o04_Node);
        
        if (verify(nodeHere))
        {
            var levelID = nodeLevel[nodeHere.nodeID];
            draw_set_color(c_white);
            scr04_DrawText(16, 200, scrString("level") + " " + string(levelID));
            var centerX = 100 + ((152 - (8 * string_length(levelName[levelID]))) / 2);
            scr04_DrawText(centerX, 200, levelName[levelID]);
            var levelFruit, levelBaby;
            
            if (levelPercent[levelID] == 100)
            {
                levelFruit = 2;
                levelBaby = 1;
            }
            else if (levelPercent[levelID] == (ESCAPE_PERCENT + BABY_PERCENT + FRUIT_PERCENT))
            {
                levelFruit = 1;
                levelBaby = 1;
            }
            else if (levelPercent[levelID] == (ESCAPE_PERCENT + (2 * FRUIT_PERCENT)))
            {
                levelFruit = 2;
                levelBaby = 0;
            }
            else if (levelPercent[levelID] == (ESCAPE_PERCENT + BABY_PERCENT))
            {
                levelFruit = 0;
                levelBaby = 1;
            }
            else if (levelPercent[levelID] == (ESCAPE_PERCENT + FRUIT_PERCENT))
            {
                levelFruit = 1;
                levelBaby = 0;
            }
            else
            {
                levelFruit = 0;
                levelBaby = 0;
            }
            
            if (levelPercent[levelID] > 0 && levelID != NUM_LEVELS)
            {
                scr04_DrawText(312, 200, string(levelFruit + levelBaby) + "/3");
            }
            else if (levelPercent[levelID] > 0 && levelID == NUM_LEVELS)
            {
            }
            else
            {
                scr04_DrawText(288, 200, scrString("unbeaten"));
            }
        }
    }
    
    var xShift;
    
    if (mapDirection == 0)
        xShift = -1;
    else
        xShift = 0;
    
    var yShift;
    
    if (mapDirection == 90)
        yShift = 1;
    else
        yShift = 0;
    
    draw_sprite_ext(s04_BabyWalking, floor(timer / 8) % 2, mapX + xShift, mapY + yShift, 1, 1, mapDirection, c_white, 1);
}

if ((state == STATE_PLAY || state == STATE_LEVEL_GEN || state == STATE_ENDING) && matchOver != DIED)
{
    draw_sprite(s04_HUD, 0, 0, 192);
    draw_set_color(c_white);
    scr04_DrawText(16, 200, scrString("level") + " " + string(lvl));
    var isRaining = false;
    
    with (o04_BoulderRain)
    {
        if (timer > 0)
            isRaining = timer;
    }
    
    var isShining = false;
    
    with (o04_BoulderSun)
    {
        if (timer > 0)
            isShining = timer;
    }
    
    if (isRaining)
    {
        draw_set_color(c_white);
        
        if ((floor(isRaining / 8) % 2) == 0)
            draw_text_bg_centered(184, 200, scrStringExt("raining", 0, 0, 3), 0, 8, 8, false);
    }
    else if (isShining)
    {
        draw_set_color(c_white);
        
        if ((floor(isShining / 8) % 2) == 0)
            draw_text_bg_centered(184, 200, scrStringExt("sun_shining", 0, 0, 3), 0, 8, 8, false);
    }
    else
    {
        var safe = true;
        
        if (verify(o04_Liz))
        {
            if (!o04_Liz.safe)
                safe = false;
            
            if (o04_Liz.baby && verify(o04_Baby))
            {
                if (!o04_Baby.safe)
                    safe = false;
            }
        }
        
        if (safe)
        {
            draw_set_color(c_white);
            draw_text_bg_centered(176, 200, scrStringExt("camouflaged", 0, 16, 3), 0, 8, 8, true);
        }
        else
        {
            draw_set_color(global.palette[9]);
            
            if (metaTrigger)
                draw_text_bg_centered(176, 200, scrStringManual("game_meta_message_4", 0), 0, 8, 8, true);
            else
                draw_text_bg_centered(176, 200, scrStringExt("exposed", 0, 16, 3), 0, 8, 8, true);
        }
    }
    
    if (lvl != NUM_LEVELS)
    {
        for (i = 0; i < 2; i++)
            draw_sprite(s04_ItemHolder, 0, 304 + (16 * i), 192);
        
        for (i = 0; i < fruits; i++)
            draw_sprite(s04_Fruit, 0, 304 + (16 * i), 192);
        
        if (rescuedBaby)
            draw_sprite_ext(s04_Baby, 0, 344, 202, 1, 1, 0, c_white, 1);
        else
            draw_sprite_ext(s04_ItemHolder, 1, 336, 194, 1, 1, 0, c_white, 1);
    }
}

if (state == STATE_MATCH_OVER)
{
    if (matchOver == HOME)
    {
        var pc = (fruits * FRUIT_PERCENT) + (rescuedBaby * BABY_PERCENT) + ESCAPE_PERCENT;
        draw_set_color(c_white);
        scr04_DrawText(16, 200, scrStringVal("escape_2", fruits + rescuedBaby));
    }
    else if (matchOver == DIED)
    {
        draw_set_color(c_white);
        scr04_DrawText(24, 200, scrString("rewind"));
        scr04_DrawText(144, 200, scrString("restart"));
        scr04_DrawText(264, 200, scrString("return_to_map"));
        
        if ((floor(timer / 8) % 2) == 0)
            draw_sprite(s04_Cursor, 0, 8 + (cursorX * 120), 200);
    }
}
