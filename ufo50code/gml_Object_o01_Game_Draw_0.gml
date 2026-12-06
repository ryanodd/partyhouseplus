if (!instance_exists(oGame))
    exit;

var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if ((state == 2 && alarm[0] < blackTransitionLength) || (state == -2 && substate == 3 && miscCount < blackTransitionLength))
{
    draw_clear(c_black);
    exit;
}
else if (instance_exists(o01__Player) && state > 0)
{
    for (var i = 0; i < o01__Player.ammoMax; i++)
    {
        if (i >= o01__Player.ammo)
            draw_sprite(s01_AmmoEmpty, image_index, _xv + 4 + (i * 3), _yv + 4);
        else
            draw_sprite(s01_Ammo, image_index, _xv + 4 + (i * 3), _yv + 4);
    }
    
    draw_sprite(s01_Key, 0, _xv + 8, _yv + 18);
    draw_text(_xv + 14, _yv + 16, string(o01_Game.keys));
}

if (state == -2)
{
    scrSetFont(global.fontTall);
    
    if (substate == 1)
    {
        scrStringDrawCenterAltExt(_xv + 96, _yv + 48, "attack", 0, 11, 4);
    }
    else if (substate == 2)
    {
        scrStringDrawCenterAltExt(_xv + 96, _yv + 48, "attack", 0, 11, 4);
        scrStringDrawCenterAltExt(_xv + 96 + 96, _yv + 48, "charge", 0, 11, 4);
    }
    else if (substate == 3)
    {
        scrStringDrawCenterAltExt(_xv + 96, _yv + 48, "attack", 0, 11, 4);
        scrStringDrawCenterAltExt(_xv + 96 + 96, _yv + 48, "charge", 0, 11, 4);
        scrStringDrawCenterAltExt(_xv + 96 + 96 + 96, _yv + 48, "sacrifice", 0, 11, 4);
    }
    
    scrSetFont(global.fontDefault);
}
else if (state == -1)
{
    var str = scrStringExt("game_over", 0, 32, 4);
    var strLength = string_length(str);
    var winWidth = (strLength * 8) + 32;
    scrDrawMenuBorder((_xv + 192) - (0.5 * winWidth), _yv + 80, winWidth, 48);
    scrSetFont(global.fontTall);
    draw_text_centered(_xv + 192, (_yv + 108) - 8, str, 8);
    scrSetFont(global.fontDefault);
}
else if (state == 0)
{
    if (oGame.fadeIn)
        exit;
    
    if (numPlayers == 2)
    {
        var str = scrStringExt("player_x", string(currPlayer + 1), 16, 4);
        var strLength = string_length(str);
        var winWidth = (strLength * 8) + 32;
        scrDrawMenuBorder((_xv + 96) - (0.5 * winWidth), (_yv + 192) - 24, winWidth, 32);
        scrSetFont(global.fontTall);
        draw_text_centered(_xv + 96, _yv + 176, str, 8);
        scrSetFont(global.fontDefault);
    }
    
    var tx = 212;
    var ty = 976;
    scrDrawMenuBorder(tx, 896, 168, 172);
    scrDrawMenuBorder(tx + 40, ty - 6, 88, 20);
    
    if (arrowBlink >= 0)
        draw_sprite_ext(s01_pPortraitArrow, 0, tx + 32, ty - 40, -1, 1, 0, c_white, 1);
    
    if (arrowBlink <= 0)
        draw_sprite_ext(s01_pPortraitArrow, 0, tx + 136, ty - 40, 1, 1, 0, c_white, 1);
    
    if (o01_Game.playerType == 1)
    {
        draw_sprite(s01_pPortraits, 1, tx + 72, 912);
        scrDrawTextCenteredPoint(scrString("name_gunner"), tx + 84, ty, 8);
        var str = scrStringSplit("desc_gunner", 17, 4);
        
        for (var i = 0; i < 4; i++)
            draw_text(tx + 16, ty + 24 + (16 * i), str[i]);
    }
    else if (o01_Game.playerType == 2)
    {
        draw_sprite(s01_pPortraits, 2, tx + 72, 912);
        scrDrawTextCenteredPoint(scrString("name_scout"), tx + 84, ty, 8);
        var str = scrStringSplit("desc_scout", 17, 4);
        
        for (var i = 0; i < 4; i++)
            draw_text(tx + 16, ty + 24 + (16 * i), str[i]);
    }
    else if (o01_Game.playerType == 3)
    {
        draw_sprite(s01_pPortraits, 3, tx + 72, 912);
        scrDrawTextCenteredPoint(scrString("name_engineer"), tx + 84, ty, 8);
        var str = scrStringSplit("desc_engineer", 17, 4);
        
        for (var i = 0; i < 4; i++)
            draw_text(tx + 16, ty + 24 + (16 * i), str[i]);
    }
    else if (o01_Game.playerType == 4)
    {
        draw_sprite(s01_pPortraits, 4, tx + 72, 912);
        scrDrawTextCenteredPoint(scrString("name_bomber"), tx + 84, ty, 8);
        
        if (hiddenMessage)
        {
            var str = string_line_breaks(scrStringManual("game_meta_message_1", 0), 17, 4);
            
            for (var i = 0; i < 4; i++)
                draw_text(tx + 16, ty + 24 + (16 * i), str[i]);
        }
        else
        {
            var str = scrStringSplit("desc_bomber", 17, 4);
            
            for (var i = 0; i < 4; i++)
                draw_text(tx + 16, ty + 24 + (16 * i), str[i]);
        }
    }
    else
    {
        draw_sprite(s01_pPortraits, 0, tx + 72, 912);
        scrDrawTextCenteredPoint(scrString("name_warrior"), tx + 84, ty, 8);
        var str = scrStringSplit("desc_warrior", 17, 4);
        
        for (var i = 0; i < 4; i++)
            draw_text(tx + 16, ty + 24 + (16 * i), str[i]);
    }
}
else if (state >= 4)
{
    if (!oGame.fadeOut)
    {
        for (var j = 0; j < 7; j++)
        {
            for (var i = 0; i < 12; i++)
                draw_sprite(sFadeBlack, 0, _xv + (i * 32), _yv + (j * 32));
        }
    }
    
    if (substate == 3 && !instance_exists(oDCut))
    {
        var str = scrStringExt("units_sacrificed", 99 - numLives - 1, 32, 4);
        scrSetFont(global.fontTall);
        scrDrawTextCentered(str, _xv, (_yv + 108) - 8, 8, 384);
        scrSetFont(global.fontDefault);
    }
}
