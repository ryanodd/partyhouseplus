if (state == MGSTATE_INACTIVE)
    exit;

if (state == MGSTATE_SELECT_GAME)
{
    if (game == 50)
    {
        draw_text_centered(centerX, centerY - 8, scrString("mg_total"), 8);
        draw_text_centered(centerX, centerY, scrString("mg_score"), 8);
        var s = totalScore;
        
        if (s < 10)
            draw_text_centered(centerX, centerY + 16, "00000" + string(s), 8);
        else if (s < 100)
            draw_text_centered(centerX, centerY + 16, "0000" + string(s), 8);
        else if (s < 1000)
            draw_text_centered(centerX, centerY + 16, "000" + string(s), 8);
        else if (s < 10000)
            draw_text_centered(centerX, centerY + 16, "00" + string(s), 8);
        else if (s < 100000)
            draw_text_centered(centerX, centerY + 16, "0" + string(s), 8);
        else
            draw_text_centered(centerX, centerY + 16, string(s), 8);
    }
    else
    {
        draw_text_centered(centerX, centerY - 8, string(names[gamesOrdered[game]]), 8);
        draw_sprite(s08_mgScene, 61, playX, playY);
        
        if (game < 9)
            draw_text_centered(centerX, centerY, "  0" + string(game + 1) + "  ", 8);
        else
            draw_text_centered(centerX, centerY, "  " + string(game + 1) + "  ", 8);
        
        var s = scores[gamesOrdered[game]];
        
        if (s > 0)
        {
            if (s < 10)
                draw_text_centered(centerX, centerY + 16, "000" + string(s), 8);
            else if (s < 100)
                draw_text_centered(centerX, centerY + 16, "00" + string(s), 8);
            else if (s < 1000)
                draw_text_centered(centerX, centerY + 16, "0" + string(s), 8);
            else
                draw_text_centered(centerX, centerY + 16, string(s), 8);
        }
    }
}
else if (state == MGSTATE_GAME_OVER)
{
    draw_rectangle_color(playX, centerY, playX + width, centerY + 16, c_black, c_black, c_black, c_black, 0);
    
    if (highscore)
    {
        draw_text_centered(centerX, centerY, scrString("mg_high"), 8);
        draw_text_centered(centerX, centerY + 8, scrString("mg_score"), 8);
    }
    else if (timeRanOut)
    {
        draw_text_centered(centerX, centerY, scrString("mg_outof"), 8);
        draw_text_centered(centerX, centerY + 8, scrString("mg_time"), 8);
    }
    else
    {
        draw_text_centered(centerX, centerY, scrString("mg_game"), 8);
        draw_text_centered(centerX, centerY + 8, scrString("mg_over"), 8);
    }
}
