function scrLibraryIntro(arg0)
{
    switch (arg0)
    {
        case 1:
            draw_clear(c_black);
            draw_sprite(sIntroPilot, ((INTRO_TIME + 4) div 8) % 2, intro_px, intro_py);
            break;
        
        case 2:
            draw_clear(c_black);
            draw_sprite(sIntroPilot, 2, INTRO_PPOSX, INTRO_PPOSY);
            break;
        
        case 3:
            draw_clear(c_black);
            draw_sprite(sIntroPilot, ((INTRO_TIME + 4) div 8) % 2, intro_px, intro_py);
            break;
        
        case 4:
            draw_clear(c_black);
            draw_sprite_ext(sIntroPilot, 3, INTRO_PPOSX, INTRO_PPOSY, -1, 1, 0, c_white, 1);
            break;
        
        case 5:
            var _d = 25;
            draw_clear(c_black);
            draw_sprite_ext(sIntroPilot, min(6, 4 + ((INTRO_TIME div 4) % 2) + ((INTRO_TIME >= _d) * 2)), intro_px, intro_py, -1, 1, 0, c_white, 1);
            draw_sprite_ext(sIntroIsabell, (INTRO_TIME div 8) % 2, intro_ix, intro_iy, -1, 1, 0, c_white, 1);
            break;
        
        case 6:
            var _d = 30;
            draw_clear(c_black);
            draw_sprite_ext(sIntroPilot, min(6, 4 + ((INTRO_TIME div 4) % 2) + ((INTRO_TIME >= _d) * 2)), intro_px, intro_py, 1, 1, 0, c_white, 1);
            draw_sprite_ext(sIntroIsabell, ((INTRO_TIME div 8) % 2) * (INTRO_TIME < _d), intro_ix, intro_iy, -1, 1, 0, c_white, 1);
            break;
        
        case 7:
            var _d = 60;
            draw_clear(c_black);
            draw_sprite_ext(sIntroPilot, min(7, 4 + ((INTRO_TIME div 4) % 2) + ((INTRO_TIME >= (_d / 2)) * 5)), intro_px, intro_py, -1, 1, 0, c_white, 1);
            draw_sprite_ext(sIntroIsabell, 0, intro_ix, intro_iy, -1, 1, 0, c_white, 1);
            break;
        
        case 8:
        case 9:
            draw_clear(c_black);
            draw_sprite_ext(sIntroPilot, 7, intro_px, intro_py, sign(0.5 - (INTRO_SCENE % 2)), 1, 0, c_white, 1);
            draw_sprite_ext(sIntroIsabell, 0, intro_ix, intro_iy, -1, 1, 0, c_white, 1);
            break;
        
        case 10:
            var _d = 24;
            draw_clear(c_black);
            draw_sprite(sIntroPilot, 7, intro_px, intro_py);
            
            if (INTRO_TIME < _d)
                draw_sprite_ext(sIntroIsabell, 6, intro_ix, intro_iy, 1, 1, (INTRO_TIME div 3) * 90, c_white, 1);
            else
                draw_sprite_ext(sIntroIsabell, 2, intro_ix, intro_iy, 1, 1, 0, c_white, 1);
            
            break;
        
        case 11:
            var _d = 72;
            var _curtainOpenTime = 50;
            draw_sprite(sIntroBG1, 0, 0, -1944 + bgY);
            draw_sprite(sIntroBG2, 0, 0, -1944 + bgY + 1080);
            draw_sprite(sIntroGrasshopper, 0, ghopX, -1944 + bgY + 1080 + ghopY);
            var _perc = max(0, INTRO_TIME / _curtainOpenTime);
            var _halfScreen = 192;
            var _rightX = round(_halfScreen + (_perc * _halfScreen));
            var _leftX = round(_halfScreen - (_perc * _halfScreen));
            draw_set_color(c_black);
            draw_rectangle(0, 0, _leftX, 216, false);
            draw_rectangle(_rightX, 0, 384, 216, false);
            draw_set_color(c_white);
            var _px = lerp(INTRO_PPOSX, 0, INTRO_TIME / _d);
            var _py = (140 - abs(lengthdir_y(48, 360 * (INTRO_TIME / _d)))) + bgY;
            draw_set_color(c_black);
            draw_ellipse(_px - 12, 148, _px + 12, 156, false);
            draw_set_color(c_white);
            draw_sprite_ext(sIntroPilot, 5, _px, _py, 1, 1, round((INTRO_TIME * 20) / 90) * 90, c_white, 1);
            var _ix = INTRO_IPOSX;
            var _iy = lerp(INTRO_IPOSY, 140, clamp((INTRO_TIME - 20) * (INTRO_TIME / 10), 0, _d) / _d) + bgY;
            
            if (INTRO_TIME > 20 && _iy < 140)
                draw_sprite_ext(sIntroIsabell, 6, _ix, _iy, 1, 1, (INTRO_TIME div 3) * 90, c_white, 1);
            else
                draw_sprite_ext(sIntroIsabell, 3 + (INTRO_TIME > (_d / 2)) + ((INTRO_TIME > (_d / 2)) * ((INTRO_TIME div 6) % 2)), _ix, _iy, 1 - (2 * (INTRO_TIME > (_d / 2))), 1, 0, c_white, 1);
            
            break;
        
        case 21:
            draw_sprite(sIntroBG1, 0, 0, -1944 + bgY);
            
            if (introAnimTimerToggle)
                draw_sprite(sIntroEyes, 1, 160, -1944 + bgY + 560);
            
            draw_sprite(sIntroBG2, 0, 0, -1944 + bgY + 1080);
            
            if (introAnimTimerToggle)
                draw_sprite(sIntroSmoke, 0, 240, -1944 + bgY + 1080);
            else
                draw_sprite(sIntroSmoke, 1, 240, -1944 + bgY + 1080);
            
            draw_sprite(sIntroGrasshopper, 1, ghopX, -1944 + bgY + 1080 + ghopY);
            var _parallaxShift = floor(parallaxCounter % 384);
            draw_sprite(sIntroBGParallax, 0, _parallaxShift - 384, -1944 + bgY);
            draw_sprite(sIntroBGParallax, 0, _parallaxShift, -1944 + bgY);
            var _ix = INTRO_IPOSX;
            var _iy = 140 + bgY;
            draw_sprite_ext(sIntroIsabell, 0, _ix, _iy, -1, 1, 0, c_white, 1);
            break;
        
        case 24:
            var screenShakeY = 0;
            
            if (screenShakeCount > 0)
                screenShakeY = (screenShakeCount % 2) * 2;
            
            draw_sprite(sIntroBG1, 0, 0, screenShakeY);
            draw_sprite(sIntroBG2, 0, 0, 1080 + screenShakeY);
            var _parallaxShift = floor(parallaxCounter % 384);
            draw_sprite(sIntroBGParallax, 0, _parallaxShift - 384, screenShakeY);
            draw_sprite(sIntroBGParallax, 0, _parallaxShift, screenShakeY);
            draw_sprite_ext(sTitleScreenPilot, 0, true_round(INTRO_PPOSX), true_round(INTRO_PPOSY) + screenShakeY, 1, 1, 0, c_white, 1);
            draw_sprite_ext(sTitleScreenIsabelle, 0, true_round(INTRO_IPOSX), true_round(INTRO_IPOSY) + screenShakeY, 1, 1, 0, c_white, 1);
            break;
    }
    
    if ((INTRO_SCENE == 1 && INTRO_TIME >= 0) || (INTRO_SCENE > 1 && INTRO_SCENE < 21))
    {
        for (var i = -48; i < 6; i++)
        {
            if ((ROPE1_Y + (i * 16)) < -16 || (ROPE1_Y + (i * 16)) > 216)
                continue;
            
            if (i > -48)
                draw_sprite(sIntroRope, (i == 5) + max(3 * min(floor(INTRO_TIME / 10) + ((INTRO_SCENE > 1) * 3), 3), 0), 192, ROPE1_Y + (i * 16));
            else
                draw_sprite_ext(sIntroRope, 10, 192, ROPE1_Y + (i * 16), 1, -1, 0, c_white, 1);
        }
    }
    
    if (arg0 != 0)
    {
        if (INTRO_SCENE >= 7)
        {
            if (INTRO_SCENE < 21)
            {
                for (var i = -1; i < 9; i++)
                    draw_sprite(sIntroRope, (((i == 8) * 2) - ((i == 8) * (INTRO_SCENE > 10))) + max(3 * min(floor(INTRO_TIME / 10) + ((INTRO_SCENE > 7) * 3), 3), 0), 352, ROPE2_Y + (i * 16));
            }
            
            if (INTRO_SCENE == 11)
                draw_sprite(sIntroRope, 11, 352, 112 - ROPE2_Y);
        }
    }
}
