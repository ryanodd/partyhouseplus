function scr35_DrawSpellUI(arg0, arg1)
{
    if (instance_exists(oTextBox))
        exit;
    
    scrGetInput(0);
    var _offset = 16;
    
    if ((gameState == UnknownEnum.Value_0 && fire1 && !outOfMenu && descending == 0) || (gameState == UnknownEnum.Value_2 && spellPosCount == 1))
    {
        with (o35_Player)
        {
            if (tiredCount != 0)
                exit;
        }
        
        draw_circle_color(191, 107, 6.2, global.palette[29], global.palette[29], 0);
        draw_circle_color(191, 107, 5.5, global.palette[4], global.palette[4], 0);
        draw_circle_color(191, 107, 2, global.palette[0], global.palette[0], 0);
        draw_sprite_ext(s35_ArrowPrompt, 0, 192 + _offset, 108, 1, 1, 0, c_white, 1);
        draw_sprite_ext(s35_ArrowPrompt, 0, 192, 108 - _offset, 1, 1, 90, c_white, 1);
        draw_sprite_ext(s35_ArrowPrompt, 0, 192 - _offset, 108, 1, 1, 180, c_white, 1);
        draw_sprite_ext(s35_ArrowPrompt, 0, 192, 108 + _offset, 1, 1, 270, c_white, 1);
        draw_set_color(c_white);
        draw_text((arg0 + 192) - (string_width(spellName) / 2), (arg1 + 216) - 16, spellName);
    }
    
    if (gameState == UnknownEnum.Value_2 && spellTime > 0)
    {
        var _p = global.palette[2];
        
        if (spellCost > mp)
            _p = global.palette[9];
        
        if (spellCost > 0)
            draw_rectangle_color(arg0 + 46, (arg1 + 216) - 16 - min(mp, 96) - 1, arg0 + 56, ((arg1 + 216) - 16 - min(mp, 96) - 1) + min(spellCost, mp), _p, _p, _p, _p, 0);
        
        scrDrawVarBar(arg0 + 96, (arg1 + 216) - 24, (arg0 + 384) - 96, (arg1 + 216) - 20, 0, (statWIS * 12) - round(spellTime - 1), statWIS * 12, global.palette[6], global.palette[17]);
        draw_set_color(c_white);
        draw_text((arg0 + 192) - (string_width(spellName) / 2), (arg1 + 216) - 16, spellName);
        _p = global.palette[4];
        
        if (spellMirror == 1)
            _p = global.palette[2];
        
        for (var i = 0; i < spellPosCount; i++)
        {
            draw_line_width_color(arg0 + 192 + (spellPosX[0][i] * 24), arg1 + 108 + (spellPosY[0][i] * 24), arg0 + 192 + (spellPosX[0][max(i - 1, 0)] * 24), arg1 + 108 + (spellPosY[0][max(i - 1, 0)] * 24), 3, _p, _p);
            draw_line_width_color(arg0 + 192 + (spellPosX[1][i] * 24), arg1 + 108 + (spellPosY[1][i] * 24), arg0 + 192 + (spellPosX[1][max(i - 1, 0)] * 24), arg1 + 108 + (spellPosY[1][max(i - 1, 0)] * 24), 3, _p, _p);
        }
        
        for (var i = 0; i < spellPosCount; i++)
        {
            draw_circle_color((arg0 + 192 + (spellPosX[1][i] * 24)) - 0.5, (arg1 + 108 + (spellPosY[1][i] * 24)) - 0.5, 2.5, global.palette[7], global.palette[7], 0);
            
            if (i == (spellPosCount - 1))
                draw_circle_color((arg0 + 192 + (spellPosX[0][i] * 24)) - 0.5, (arg1 + 108 + (spellPosY[0][i] * 24)) - 0.5, 5.5, _p, _p, 0);
            
            draw_circle_color((arg0 + 192 + (spellPosX[0][i] * 24)) - 0.5, (arg1 + 108 + (spellPosY[0][i] * 24)) - 0.5, 2.5, global.palette[0], global.palette[0], 0);
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_2 = 2
}
