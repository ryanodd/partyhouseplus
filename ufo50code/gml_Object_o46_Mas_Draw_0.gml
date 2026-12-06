var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (state == 0)
{
    draw_clear_alpha(c_black, 1);
    
    if (global.numPlayers == 1)
    {
        draw_sprite(s46_Player1, 2, _xv + 184, _yv + 104);
    }
    else
    {
        draw_sprite(s46_Player1, 2, (_xv + 184) - 16, _yv + 104);
        draw_sprite(s46_Player2, 2, _xv + 184, _yv + 104);
    }
    
    draw_text(_xv + 192, _yv + 104, "X" + string(global.g46_continues));
    
    if (room == rm46_PhotoShoot06)
    {
        draw_text(_xv + 72, _yv + 160, scrString("pro_intro"));
    }
    else if (global.g46_practice == 0)
    {
        var strNext = string_format(extend[global.g46_extchain] - global.g46_extscore, 6, 0);
        strNext = string_replace_all(strNext, " ", "0");
        draw_text(_xv + 136, _yv + 160, scrString("to_next") + ": " + strNext);
    }
    else
    {
        draw_text(_xv + 136, _yv + 160, scrString("practice_mode_1"));
    }
}
else if (state == 1)
{
    if (global.numPlayers == 1)
    {
        draw_sprite(s46_Player1, 2, xIntro + 8, y + 8);
    }
    else
    {
        draw_sprite(s46_Player1, 2, xIntro + 8, (y + 8) - 8);
        draw_sprite(s46_Player2, 2, xIntro + 8, y + 8 + 8);
    }
}

if (drawHUD)
{
    draw_sprite(s46_HudA, 0, _xv + 8, _yv + 8);
    
    if (verify(p1))
    {
        var pCharge = 10;
        var iindx = 2;
        
        if (p1.photoCharge < p1.photoChargeMax)
        {
            pCharge = ((p1.photoCharge / p1.photoChargeMax) * 10) - 1;
            iindx = 0;
        }
        
        for (var i = 0; i < pCharge; i++)
            draw_sprite(s46_HudB, iindx, _xv + 19 + (3 * i), _yv + 11);
    }
    
    draw_text(_xv + 16, _yv + 24, strScore[0]);
    
    if (extFlash == 0)
    {
        for (var i = 0; i < extbar; i++)
            draw_sprite(s46_HudC, 0, _xv + 8, (_yv + 28) - (4 * i));
    }
    else if ((extFlash % 4) != 0)
    {
        for (var i = 0; i < 6; i++)
            draw_sprite(s46_HudC, 2, _xv + 8, (_yv + 28) - (4 * i));
    }
    
    if (global.numPlayers == 2)
    {
        draw_sprite(s46_HudA, 1, _xv + 320, _yv + 8);
        
        if (verify(p2))
        {
            var pCharge = 10;
            var iindx = 2;
            
            if (p2.photoCharge < p2.photoChargeMax)
            {
                pCharge = ((p2.photoCharge / p2.photoChargeMax) * 10) - 1;
                iindx = 1;
            }
            
            for (var i = 0; i < pCharge; i++)
                draw_sprite(s46_HudB, iindx, _xv + 323 + (3 * i), _yv + 11);
        }
        
        draw_text(_xv + 320, _yv + 24, strScore[1]);
        
        if (extFlash == 0)
        {
            for (var i = 0; i < extbar; i++)
                draw_sprite(s46_HudC, 1, _xv + 372, (_yv + 28) - (4 * i));
        }
        else if ((extFlash % 4) != 0)
        {
            for (var i = 0; i < 6; i++)
                draw_sprite(s46_HudC, 2, _xv + 372, (_yv + 28) - (4 * i));
        }
    }
    
    if (warningState == 1 && (warningTime % 40) < 30)
    {
        draw_text(_xv + 72, _yv + 16, scrString("boss_warning_1"));
        draw_text(_xv + 72, _yv + 24, scrString("boss_warning_2"));
    }
}

if (state == 20)
{
    scrSetFont(global.fontTall);
    draw_text(_xv + 160, _yv + 112, scrString("game_over"));
    scrSetFont(global.fontDefault);
}
else if (state == 30)
{
    draw_clear_alpha(c_black, 1);
}
else if (state == 31)
{
    draw_sprite(bg46_PhotoShootMap, 0, _xv, _yv);
    
    for (var i = 0; i < level; i++)
        draw_sprite(s46_MapCursor, i + 1, _xv + xMap[i], _yv + yMap[i]);
    
    scrSetFont(global.fontTall);
    draw_text(_xv + 96, _yv + 16, scrString("next_stop") + stageName[level]);
    scrSetFont(global.fontDefault);
    
    if (mapCursor == 1)
        draw_sprite(s46_MapCursor, 0, _xv + xMap[level], _yv + yMap[level]);
}
else if (state == 50)
{
    draw_clear_alpha(c_black, 1);
    scrSetFont(global.fontTall);
    draw_text(_xv + 128, _yv + 24, scrString("practice_mode_1"));
    scrSetFont(global.fontDefault);
    
    for (var i = 0; i < 5; i++)
        draw_text(_xv + 136, _yv + 96 + (16 * i), string(i + 1) + "." + stageName[i]);
    
    draw_sprite(s46_Arrow, 0, _xv + 120, _yv + 96 + (16 * menuSel));
}
else if (state == 60)
{
    draw_clear_alpha(c_black, 1);
}
else if (state == 61)
{
    draw_clear_alpha(c_black, 1);
    draw_sprite(s46_Ending, endingType, _xv + 112, _yv + 24);
    
    for (var i = 0; i < 5; i++)
        scrDrawTextCentered(endText[i][endingType], _xv, _yv + 136 + (8 * i), 8, 384);
}
else if (state == 62)
{
    draw_clear_alpha(c_black, 1);
    var xPos = polaroidX + _xv;
    var yPos = polaroidY + _yv;
    draw_sprite(s46_pPhotoBomb, 0, xPos, yPos);
    
    if (global.g46_photoSprite[currPhotoID] != -1)
        draw_sprite(global.g46_photoSprite[currPhotoID], global.g46_photoImage[currPhotoID], xPos, yPos);
    else
        draw_sprite(s46_PhotoNope, 0, xPos, yPos);
    
    draw_set_color(c_black);
    scrSetFont(global.fontNoShadow);
    scrStringDrawCE(xPos, yPos + 40, "enemy_" + string(currPhotoID), 0);
    scrFontDefault();
    draw_sprite_ext(s46_PhotoFade, 0, xPos, yPos, 1, 1, 0, c_white, lerp(1, 0, min(polaroidTimer, 24) / 24));
}
else if (state == 63)
{
    draw_clear_alpha(c_black, 1);
    scrSetFont(global.fontTall);
    scrStringDrawCE(_xv + 192, _yv + 88, "the_end", 2);
    scrSetFont(global.fontDefault);
}

if (extFlash > 0)
{
    var iiflash = floor(extFlash / 5) % 2;
    
    if (verify(p1))
        draw_sprite(s46_1up, iiflash, p1.x, p1.y - 16);
    
    if (verify(p2))
        draw_sprite(s46_1up, iiflash, p2.x, p2.y - 16);
}
