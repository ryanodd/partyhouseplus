function scr06_AidBall()
{
    var _textbox_width = (global.g06_tw / 8) - 4;
    
    for (var _v = 0; _v < 15; _v++)
    {
        if (o06__Game.npcHelp[_v] != "")
        {
            switch (o06__Game.npcHelp[_v])
            {
                case "temple_north":
                    var _str = scrStringSplit("savedby_temple_north", _textbox_width, 3);
                    scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, "", scrString("savedby_presage"), "", _str[0], _str[1], _str[2], "", scrStringFormat(scrString("strokes_gain_x"), 10), "");
                    o06__Game.golfStrokes += 10;
                    break;
                
                case "temple_east":
                    var _str = scrStringSplit("savedby_temple_east", _textbox_width, 3);
                    scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, "", scrString("savedby_presage"), "", _str[0], _str[1], _str[2], "", scrStringFormat(scrString("strokes_gain_x"), 15), "");
                    o06__Game.golfStrokes += 15;
                    break;
                
                case "desert_cave":
                    var _str = scrStringSplit("savedby_desert_cave", _textbox_width, 3);
                    scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, "", scrString("savedby_presage"), "", _str[0], _str[1], _str[2], "", scrStringFormat(scrString("strokes_gain_x"), 5), "");
                    o06__Game.golfStrokes += 5;
                    
                    with (oEnemy)
                    {
                        if (scrOnScreenEx(32 + z))
                            instance_destroy();
                    }
                    
                    break;
                
                case "water_save_cave":
                    var _str = scrStringSplit("savedby_water_save_cave", _textbox_width, 3);
                    scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, "", scrString("savedby_presage"), "", _str[0], _str[1], _str[2], "", scrStringFormat(scrString("strokes_gain_x"), 10), "");
                    o06__Game.golfStrokes += 10;
                    break;
                
                case "water_cave":
                    var _str = scrStringSplit("savedby_water_cave", _textbox_width, 3);
                    scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, "", scrString("savedby_presage"), "", _str[0], _str[1], _str[2], "", scrStringFormat(scrString("strokes_gain_x"), 5), "");
                    o06__Game.golfStrokes += 5;
                    break;
                
                case "lake_center":
                    var _str = scrStringSplit("savedby_lake_center", _textbox_width, 3);
                    scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, "", scrString("savedby_presage"), "", _str[0], _str[1], _str[2], "", scrStringFormat(scrString("strokes_gain_x"), 15), "");
                    o06__Game.golfStrokes += 15;
                    break;
                
                case "im_lost":
                    var _str = scrStringSplit("savedby_im_lost", _textbox_width, 3);
                    scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, "", scrString("savedby_presage"), "", _str[0], _str[1], _str[2], "", scrStringFormat(scrString("strokes_gain_x"), 15), "");
                    o06__Game.golfStrokes += 15;
                    break;
                
                case "sandman":
                    var _str = scrStringSplit("savedby_sandman", _textbox_width, 3);
                    scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, "", scrString("savedby_presage"), "", _str[0], _str[1], _str[2], "", scrStringFormat(scrString("strokes_gain_x"), 10), "");
                    o06__Game.golfStrokes += 10;
                    break;
                
                default:
                    scrDrawTextBox("THIS IS ERROR TEXT.", "SOMETHING HAS GONE WRONG.", "...");
                    break;
            }
            
            o06__Game.npcHelp[_v] = "";
            break;
        }
    }
}
