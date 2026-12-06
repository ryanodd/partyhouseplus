var _flipOkay = false;
var _txt = "";

switch (switchID)
{
    case "BOULDER":
        _txt = "env_boulder_switch";
        
        with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) - 96, o35_iBoulder))
        {
            alarm[0] = 20;
            ox = other.ox;
            oy = other.oy;
            rollDir = 0;
            
            repeat (4)
            {
                var _check = o35_Game.map[ox + lengthdir_x(1, rollDir)][oy + lengthdir_y(1, rollDir)];
                
                if (_check != "0" && _check != "5" && _check != "6" && _check != "9")
                    rollDir += 90;
                else
                    break;
            }
        }
        
        _flipOkay = true;
        break;
    
    case "SLIME":
        _txt = "env_slime_switch";
        
        with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)) - 96, o35_iSlime))
        {
            alarm[0] = 20;
            ox = other.ox;
            oy = other.oy;
            
            repeat (4)
            {
                if (o35_Game.map[ox + lengthdir_x(1, rollDir)][oy + lengthdir_y(1, rollDir)] == "1")
                    rollDir += 90;
                else
                    break;
            }
        }
        
        _flipOkay = true;
        break;
    
    case "ENVIRON FLIP":
        _txt = "env_slime_alter_switch";
        
        with (o35_Game)
        {
            for (var _xx = 0; _xx < (mapSize - 1); _xx++)
            {
                for (var _yy = 0; _yy < (mapSize - 1); _yy++)
                {
                    if (map[_xx][_yy] == "p")
                        map[_xx][_yy] = "6";
                    else if (map[_xx][_yy] == "6")
                        map[_xx][_yy] = "p";
                }
            }
        }
        
        _flipOkay = true;
        break;
    
    default:
        _txt = "env_switch_gate";
        
        with (o35_Game)
        {
            for (var _xx = 0; _xx < mapSize; _xx++)
            {
                for (var _yy = 0; _yy < mapSize; _yy++)
                {
                    if (map[_xx][_yy] == other.switchID)
                    {
                        map[_xx][_yy] = "8";
                        
                        if (map[_xx][_yy + 1] == "*")
                        {
                            map[_xx][_yy] = "*";
                            map[_xx][_yy + 1] = "1";
                            
                            with (o35_iSetpiece)
                            {
                                if (ox == _xx && oy == (_yy + 1))
                                    oy -= 1;
                            }
                        }
                        
                        _flipOkay = true;
                    }
                }
            }
        }
        
        break;
}

if (_flipOkay)
{
    with (o35_Game)
        scrSfx(soundFlipSwitch, 50);
    
    scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, _txt);
    flipped = true;
    
    if (o35_Game.currentEnviron == 1)
        si = (si == 58) ? 61 : 58;
    else if (o35_Game.currentEnviron == 2)
        si = (si == 64) ? 67 : 64;
    else
        si = (si == 24) ? 27 : 24;
}

used = true;
