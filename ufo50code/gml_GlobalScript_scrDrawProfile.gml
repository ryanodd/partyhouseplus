function scrDrawProfile(arg0, arg1, arg2)
{
    scrDrawMenuBorder(arg0, arg1, 256, 32);
    scrSetFont(global.fontTall);
    var _textTop = arg1 + 8;
    draw_text(arg0 + 16, _textTop, profileName[arg2]);
    
    if (fileExists[arg2] == 0)
    {
        draw_set_halign(fa_right);
        draw_text(arg0 + 168, _textTop, scrString("prof_stat_empty"));
        draw_set_halign(fa_left);
    }
    else
    {
        draw_set_halign(fa_right);
        draw_text_bg(arg0 + 160, _textTop, " " + scrTimeFormat(timePlayed[arg2], 2), 0, 8, 16, false, true);
        scrSetFont(global.fontDefault);
        draw_text(arg0 + 184, _textTop + 8, ":" + scrTimeFormat(timePlayed[arg2], -3));
        draw_set_halign(fa_left);
        var _winsAddX = 216;
        draw_sprite(sWinIcons, global.GOLD_WIN, arg0 + _winsAddX, _textTop);
        var winString;
        
        if (goldWins[arg2] < 10)
            winString = "0" + string(goldWins[arg2]);
        else
            winString = string(goldWins[arg2]);
        
        draw_text(arg0 + _winsAddX + 16, _textTop, winString);
        draw_sprite(sWinIcons, global.CHERRY_WIN, arg0 + _winsAddX, _textTop + 8);
        
        if (cherryWins[arg2] < 10)
            winString = "0" + string(cherryWins[arg2]);
        else
            winString = string(cherryWins[arg2]);
        
        draw_text(arg0 + _winsAddX + 16, _textTop + 8, winString);
    }
}
