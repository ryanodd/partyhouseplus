var xview = camera_get_view_x(view_get_camera(0));
var yview = camera_get_view_y(view_get_camera(0));

if (state == STATE_WAR_SETUP)
{
    draw_clear_alpha(global.palette[31], 1);
    draw_set_color(c_white);
    scrSetFont(fontTall);
    scrStringDrawCenterAltExt(192, 64, "battle_setup_1", 0, 0, 3);
    scrSetFont(fontDefault);
    scrStringDrawCenterAltExt(192, 96, "battle_setup_2", 0, 0, 3);
    scrSetFont(fontTall);
    
    if (numRounds < 10)
        draw_text_centered(xview + 192, 112, " " + string(numRounds), 8);
    else
        draw_text_centered(192, 112, string(numRounds), 8);
    
    draw_sprite(s21_RoundArrows, 0 + holdLeft, 160, 112);
    draw_sprite(s21_RoundArrows, 2 + holdRight, 216, 112);
    scrSetFont(fontDefault);
    draw_set_color(global.palette[6]);
    scrStringDrawExt(72, 96, "battle_name_1", 0, 2, 0);
    draw_set_color(global.palette[9]);
    scrStringDrawExt(296, 96, "battle_name_2", 0, 2, 0);
    draw_sprite_ext(s21_Waldorf, 0, 80, 120, 1, 1, 0, c_white, 1);
    draw_sprite_ext(s21_Waldorf2, 0, 304, 120, -1, 1, 0, c_white, 1);
}

if (state == STATE_LEVEL_GEN)
    draw_clear_alpha(c_black, 1);

if ((state == STATE_PLAY || state == STATE_FINAL_ROOM) && numPlayers == 1)
{
    draw_sprite(s21_HUD, 0, xview, yview);
    
    if (verify(waldorf))
    {
        scrDrawVarBar(xview + 17, yview + 9, xview + 70, yview + 14, false, waldorf.flapEnergy, waldorf.MAX_FLAP_ENERGY, global.palette[18], -1);
        scrDrawVarBar(xview + 17, yview + 9, xview + 70, yview + 14, false, waldorf.flapEnergy - waldorf.flapDelta, waldorf.MAX_FLAP_ENERGY, global.palette[2], -1);
        
        for (var i = 0; i < min(waldorf.puffinCount, 6); i++)
            draw_sprite(s21_HUD, 1, xview + 8 + (8 * i), yview + 24);
        
        for (var i = 0; i < min(waldorf.keys, 2); i++)
            draw_sprite(s21_HUD, 2, xview + 56 + (8 * i), yview + 24);
    }
    
    scrSetFont(fontDefault);
    draw_set_color(c_white);
    draw_text(xview + 8, yview + 16 + 1, string(shells));
    
    if (shells < 10)
        draw_sprite(s21_ShopWindow, 2, xview + 16, yview + 16 + 1);
    else if (shells < 100)
        draw_sprite(s21_ShopWindow, 2, xview + 24, yview + 16 + 1);
    else
        draw_sprite(s21_ShopWindow, 2, xview + 32, yview + 16 + 1);
    
    draw_text(xview + 40, yview + 16 + 1, string_format(percent, 3, 0));
    
    if (verify(waldorf))
    {
        if (waldorf.state == waldorf.SEARCHING)
            draw_sprite(s21_Search, 0, xview, yview);
    }
}

if ((state == STATE_PLAY || state == STATE_BATTLE_OVER || state == STATE_BATTLE_INTRO) && numPlayers == 2)
{
    draw_sprite(s21_HUD, 3, xview, yview);
    
    if (verify(waldorf))
    {
        scrDrawVarBar(xview + 25, yview + 9, xview + 70, yview + 14, false, waldorf.flapEnergy, waldorf.MAX_FLAP_ENERGY, global.palette[18], -1);
        scrDrawVarBar(xview + 25, yview + 9, xview + 70, yview + 14, false, waldorf.flapEnergy - waldorf.flapDelta, waldorf.MAX_FLAP_ENERGY, global.palette[2], -1);
    }
    
    draw_set_color(c_white);
    scrSetFont(fontDefault);
    scrStringDrawExt(xview + 8, yview + 8 + 1, "battle_name_1", 0, 2, 0);
    draw_sprite(s21_HUD, wins[1] + 4, xview + 72, yview + 8);
    draw_sprite(s21_HUD, 3, xview + 296, yview);
    
    if (verify(waldorf2))
    {
        scrDrawVarBar(xview + 296 + 25, yview + 9, xview + 296 + 70, yview + 14, false, waldorf2.flapEnergy, waldorf2.MAX_FLAP_ENERGY, global.palette[18], -1);
        scrDrawVarBar(xview + 296 + 25, yview + 9, xview + 296 + 70, yview + 14, false, waldorf2.flapEnergy - waldorf2.flapDelta, waldorf2.MAX_FLAP_ENERGY, global.palette[2], -1);
    }
    
    draw_set_color(c_white);
    scrSetFont(fontDefault);
    scrStringDrawExt(xview + 296 + 8, yview + 8 + 1, "battle_name_2", 0, 2, 0);
    draw_sprite(s21_HUD, wins[2] + 4, xview + 296 + 72, yview + 8);
}

if (state == STATE_JOURNEY_OVER)
{
    if (subState >= 4)
    {
        draw_set_color(c_white);
        scrSetFont(fontDefault);
        scrStringDrawCenterAltExt(xview + 192, yview + 32, "game_over_1", 0, 0, 3);
        scrStringDrawCenterAltExt(xview + 192, yview + 48, "game_over_2", 0, 0, 1);
        scrStringDrawCenterAltExt(xview + 192, yview + 64, "game_over_3", 0, 0, 1);
        draw_sprite(s21_Selector, 0, xview + 168, yview + 48 + (wakeY * 16));
        
        if (highestPercent < 100)
        {
            draw_sprite(s21_HUD, 10, xview, yview);
            draw_text(xview + 8, yview + 8, scrStringExt("best_score", 0, 5, 0) + string_format(highestPercent, 3, 0));
        }
        else
        {
            draw_sprite(s21_HUD, 11, xview, yview);
            draw_text(xview + 8, yview + 8, scrStringExt("best_score", 0, 5, 0) + string_format(highestShells, 3, 0));
        }
    }
    else if (subState == 1 && scrTransitionDone())
    {
        draw_clear_alpha(c_black, 1);
    }
}

if (state == STATE_BATTLE_OVER)
{
    draw_set_color(c_white);
    scrSetFont(fontDefault);
    
    if (endCondition == P1_WIN && flicker16)
    {
        draw_text_bg_centered(xview + 192, yview + 96, scrStringExt("battle_over_1", 0, 0, 3), 0, 8, 8, false);
        draw_text_bg_centered(xview + 192, yview + 96 + 8, string(wins[1]) + "-" + string(wins[2]), 0, 8, 8, false);
    }
    
    if (endCondition == P2_WIN && flicker16)
    {
        draw_text_bg_centered(xview + 192, yview + 96, scrStringExt("battle_over_2", 0, 0, 3), 0, 8, 8, false);
        draw_text_bg_centered(xview + 192, yview + 96 + 8, string(wins[1]) + "-" + string(wins[2]), 0, 8, 8, false);
    }
}

if (state == STATE_WAR_OVER)
{
    scrSetFont(fontTall);
    var winMsg;
    
    if (endCondition == 1)
        winMsg = scrStringExt("battle_over_3", 0, 0, 3);
    
    if (endCondition == 2)
        winMsg = scrStringExt("battle_over_4", 0, 0, 3);
    
    var leftX = (384 - (string_length(winMsg) * 8)) / 2;
    var r = rainbowIndex;
    
    for (var i = 1; i <= string_length(winMsg); i++)
    {
        var color = global.palette[rainbow[r++]];
        
        if (r > 6)
            r = 0;
        
        draw_set_color(color);
        draw_text(xview + leftX + ((i - 1) * 8), yview + 64, string_char_at(winMsg, i));
    }
    
    if (endCondition == P1_WIN)
    {
        draw_sprite(s21_Waldorf, 0, xview + 192, yview + 112);
        draw_sprite(s21_Waldorf, 18, xview + 192, yview + 112);
    }
    
    if (endCondition == P2_WIN)
    {
        draw_sprite(s21_Waldorf2, 0, xview + 192, yview + 112);
        draw_sprite(s21_Waldorf2, 18, xview + 192, yview + 112);
    }
    
    draw_sprite(s21_PlatformDisintegrating, 0, xview + 176, yview + 128);
}

if (state == STATE_FINAL_SCENE)
{
    if (subState <= 2)
    {
        draw_sprite(s21_SignWindow, 0, xview + 96, yview + 8);
        scrSetFont(fontDefault);
        draw_set_color(c_white);
        draw_text_ext(xview + 96 + 16, yview + 8 + 8, scrMessageWrite(2), 16, 160);
    }
    else if (subState >= 3 && subState <= 6)
    {
        draw_clear_alpha(c_black, 1);
    }
}

if (state == STATE_CREDITS)
{
    if (shells < CHERRY_TARGET)
        draw_clear_alpha(global.palette[29], 1);
    
    if (subState >= 1)
    {
        draw_sprite(s21_HUD, 11, xview, yview - 1);
        draw_set_color(c_white);
        scrSetFont(fontDefault);
        draw_text(xview + 8, yview + 8, scrStringExt("best_score", 0, 5, 0) + string_format(highestShells, 3, 0));
    }
    
    if (subState == 3)
    {
    }
}
