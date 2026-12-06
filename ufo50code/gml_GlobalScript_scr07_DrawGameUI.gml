function scr07_DrawGameUI(arg0, arg1)
{
    if (instance_exists(oTextBox))
        exit;
    
    scrSetFont(global.fontTerminal);
    draw_sprite(s07_HUD, clamp(cloneMax, 2, 5), arg0 + 8, arg1 + 24);
    
    for (var _cc = 0; _cc < cloneCount; _cc++)
        draw_sprite(s07_Gene, 0, arg0 + 29 + (8 * _cc), arg1 + 27);
    
    var _hudFlash = 0;
    
    if (showRefresh)
    {
        _hudFlash = lerp(0, 6, floor(hpDraw / 2) % 2);
        
        if (hpDraw == hpMax)
            showRefresh = false;
    }
    
    draw_sprite(s07_HUD, _hudFlash, arg0 + 8, arg1 + 8);
    draw_set_color(global.palette[2]);
    draw_text(arg0 + 29, arg1 + 12, string_format(max(hpDraw, 0), 3, 0));
    
    if (bossActive || bossHPDraw > 0)
    {
        draw_sprite(s07_HUD, 1, (arg0 + 384) - 8 - 48 - 16, arg1 + 8);
        draw_set_halign(fa_right);
        draw_set_color(global.palette[2]);
        draw_text((arg0 + 384) - 28, arg1 + 12, string(max(round(bossHPDraw), 0)));
        draw_set_halign(fa_left);
    }
    
    draw_set_color(c_white);
    var n = 0;
    
    for (var i = 0; i < 4; i++)
    {
        if (modSlot[i] != 99)
            continue;
        
        draw_sprite(s07_ModSmall, i, arg0 + 8, arg1 + 40 + (24 * n));
        n++;
    }
}
