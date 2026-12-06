function scr45_UIStageSelect()
{
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    if (global.cheatID == 1)
        exit;
    
    if (substate == 1000 && !instance_exists(oTextBox))
    {
        scrSetFont(global.fontTall);
        draw_sprite(s45_MapRoom_Bottom, 0, _xview, (_yview + 216) - 56);
        draw_sprite(s45_MapRoom_Previews, sel, _xview + 8, (_yview + 216) - 48);
        
        if (sel == 0)
        {
            scrDrawTextCentered(scrString("mission1_name"), _xview + 72, (_yview + 216) - 36, 8, 184);
            scrSetFont(global.fontDefault);
            
            if (o45__Game.missionStatus.octavio.captured)
            {
                draw_text(_xview + 272, (_yview + 216) - 43, scrString("owl_captured"));
            }
            else if (o45__Game.missionStatus.octavio.won)
            {
                draw_text(_xview + 272, (_yview + 216) - 43, scrStringFormat(scrString("score_curr"), string(score_45[sel])));
            }
            else
            {
                draw_set_color(global.palette[16]);
                draw_text(_xview + 272, (_yview + 216) - 43, scrStringFormat(scrString("score_best"), string(best_45[sel])));
                draw_set_color(global.palette[0]);
            }
        }
        else if (sel == 1)
        {
            scrDrawTextCentered(scrString("mission2_name"), _xview + 72, (_yview + 216) - 36, 8, 184);
            scrSetFont(global.fontDefault);
            
            if (o45__Game.missionStatus.engle.captured)
            {
                draw_text(_xview + 272, (_yview + 216) - 43, scrString("owl_captured"));
            }
            else if (o45__Game.missionStatus.engle.won)
            {
                draw_text(_xview + 272, (_yview + 216) - 43, scrStringFormat(scrString("score_curr"), string(score_45[sel])));
            }
            else
            {
                draw_set_color(global.palette[16]);
                draw_text(_xview + 272, (_yview + 216) - 43, scrStringFormat(scrString("score_best"), string(best_45[sel])));
                draw_set_color(global.palette[0]);
            }
        }
        else if (sel == 2)
        {
            scrDrawTextCentered(scrString("mission3_name"), _xview + 72, (_yview + 216) - 36, 8, 184);
            scrSetFont(global.fontDefault);
            
            if (o45__Game.missionStatus.guin.captured)
            {
                draw_text(_xview + 272, (_yview + 216) - 43, scrString("owl_captured"));
            }
            else if (o45__Game.missionStatus.guin.won)
            {
                draw_text(_xview + 272, (_yview + 216) - 43, scrStringFormat(scrString("score_curr"), string(score_45[sel])));
            }
            else
            {
                draw_set_color(global.palette[16]);
                draw_text(_xview + 272, (_yview + 216) - 43, scrStringFormat(scrString("score_best"), string(best_45[sel])));
                draw_set_color(global.palette[0]);
            }
        }
        else if (sel == 3)
        {
            scrDrawTextCentered(scrString("mission4_name"), _xview + 72, (_yview + 216) - 36, 8, 184);
            scrSetFont(global.fontDefault);
            
            if (o45__Game.missionStatus.huxley.captured)
            {
                draw_text(_xview + 272, (_yview + 216) - 43, scrString("owl_captured"));
            }
            else if (o45__Game.missionStatus.huxley.won)
            {
                draw_text(_xview + 272, (_yview + 216) - 43, scrStringFormat(scrString("score_curr"), string(score_45[sel])));
            }
            else
            {
                draw_set_color(global.palette[16]);
                draw_text(_xview + 272, (_yview + 216) - 43, scrStringFormat(scrString("score_best"), string(best_45[sel])));
                draw_set_color(global.palette[0]);
            }
        }
        
        var _totalScore = string_replace_all(string_format(clamp(scr45_GetScoreTotal(), 0, 9999), 4, 0), " ", "0");
        draw_text(_xview + 272, (_yview + 216) - 19, scrStringFormat(scrString("score_full"), _totalScore));
    }
    else if (substate == 1503)
    {
        var _drawChoice = true;
        
        with (oTextBox)
        {
            if (currStr <= 3)
                _drawChoice = false;
        }
        
        if (_drawChoice)
        {
            var _x = (_xview + 384) - 88;
            var _y = (_yview + 216) - 136 - 16;
            scrDrawMenuBorder(_x, _y, 72, 88);
            var _name;
            _name[0] = scrString("owlname_1");
            _name[1] = scrString("owlname_2");
            _name[2] = scrString("owlname_3");
            _name[3] = scrString("owlname_4");
            _name[4] = scrString("option_back");
            
            for (var a = 0; a < 5; a++)
            {
                if (charFree[a])
                {
                    draw_set_color(global.palette[0]);
                    
                    if (charSelected == a)
                        draw_sprite(sMenuHand, 0, _x - 12, _y + (a * 16) + 5);
                    
                    draw_text(_x + 8 + ((a == charSelected) * 2), _y + 8 + (a * 16), _name[a]);
                }
                else
                {
                    draw_set_color(global.palette[16]);
                    draw_text(_x + 8, _y + 8 + (a * 16), _name[a]);
                }
            }
            
            draw_set_color(global.palette[0]);
        }
    }
    
    if (modeTransition > 0)
    {
        for (var i = 0; i < 216; i += 16)
        {
            var _x1 = (_xview + 384) - ((modeTransition div 32) * 32) - ((i + ((modeTransition div 64) * 64)) % 64) - (i % 48);
            var _y1 = _yview + i;
            var _x2 = _xview + 384;
            var _y2 = (_y1 + 16) - 1;
            draw_rectangle_color(_x1, _y1, _x2, _y2, c_black, c_black, c_black, c_black, 0);
        }
        
        if (modeTransition > 384 && substate != GAMESUBST_HALFTIME)
        {
            scrSetFont(global.fontTall);
            
            if (sel == 0)
                scrDrawTextCentered(scrString("mission1_name"), _xview, _yview + 108, 8, 384);
            else if (sel == 1)
                scrDrawTextCentered(scrString("mission2_name"), _xview, _yview + 108, 8, 384);
            else if (sel == 2)
                scrDrawTextCentered(scrString("mission3_name"), _xview, _yview + 108, 8, 384);
            else if (sel == 3)
                scrDrawTextCentered(scrString("mission4_name"), _xview, _yview + 108, 8, 384);
            
            scrSetFont(global.fontDefault);
        }
    }
    else if (modeTransition < 0)
    {
        for (var i = 0; i < 216; i += 16)
        {
            var _x1 = _xview;
            var _y1 = _yview + i;
            var _x2 = _xview - ((modeTransition div 32) * 32) - ((i + ((modeTransition div 64) * 64)) % 64) - (i % 48);
            var _y2 = (_y1 + 16) - 1;
            draw_rectangle_color(_x1, _y1, _x2, _y2, c_black, c_black, c_black, c_black, 0);
        }
    }
}
