with (o30_Game)
{
    if (state == STATE_FIGHT)
    {
        draw_set_color(c_white);
        scrSetFont(fontTall);
        
        if (numPlayers == 1)
        {
            str = scrStringVal("prize", prize);
            draw_text(PRIZE_X, PRIZE_Y, str);
        }
        
        draw_set_halign(fa_right);
        var str = scrStringVal("enemies", enemiesLeft);
        draw_text(ENEMIES_X, ENEMIES_Y, str);
        draw_set_halign(fa_left);
    }
}
