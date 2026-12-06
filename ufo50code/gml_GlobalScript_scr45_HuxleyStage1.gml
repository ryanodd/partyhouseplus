function scr45_HuxleyStage1()
{
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    switch (timer / 120)
    {
        case 1:
            obj = instance_create(_xview + screenWidth + 64, _yview + 64, o45_eCycle);
            obj.mode = 1;
            break;
        
        case 2:
            obj = instance_create(_xview + screenWidth + 64, _yview + 128, o45_eCycle);
            break;
        
        case 3:
            obj = instance_create(_xview + screenWidth + 64, _yview + 192, o45_eCycle);
            obj.mode = 2;
            break;
        
        case 5:
            obj = instance_create(_xview + screenWidth + 64, _yview + 64, o45_eCycle);
            obj.mode = 1;
            obj = instance_create(_xview + screenWidth + 64, _yview + 192, o45_eCycle);
            obj.mode = 2;
            break;
        
        case 6:
            obj = instance_create(_xview + screenWidth + 64, _yview + 128, o45_eCycle);
            break;
        
        case 7:
            break;
        
        case 9:
            obj = instance_create(_xview + screenWidth + 64, (_yview + 192) - 16, o45_eCarWhite);
            break;
        
        case 11:
            for (var i = 0; i < 6; i++)
            {
                obj = instance_create(_xview + screenWidth + 64 + (48 * i), _yview + 64, o45_eRoller);
                obj.mode = 1;
            }
            
            break;
        
        case 14:
            with (instance_create(_xview + screenWidth + 64, _yview + 64, o45_eCycle))
                mode = 1;
            
            instance_create(_xview + screenWidth + 64 + 96, _yview + 128, o45_eCycle);
            
            with (instance_create(_xview + screenWidth + 64 + 96 + 96, _yview + 192, o45_eCycle))
                mode = 2;
            
            break;
        
        case 16:
            obj = instance_create(_xview + screenWidth + 64, _yview + 112, o45_eCarWhite);
            break;
        
        case 17:
            obj = instance_create(_xview + screenWidth + 64, (_yview + 192) - 16, o45_eCarBrown);
            obj.mode = 2;
            break;
        
        case 19:
            for (var i = 0; i < 6; i++)
                obj = instance_create(_xview + screenWidth + 64 + (64 * i), _yview + 64, o45_eRoller);
            
            break;
        
        case 20:
            for (var i = 0; i < 6; i++)
                obj = instance_create(_xview + screenWidth + 64 + (64 * i), _yview + 128, o45_eRoller);
            
            break;
        
        case 21:
            for (var i = 0; i < 6; i++)
                obj = instance_create(_xview + screenWidth + 64 + (64 * i), (_yview + 192) - (i * 16), o45_eRoller);
            
            break;
        
        case 23:
            for (var i = 0; i < 6; i++)
                obj = instance_create(_xview + screenWidth + 384 + (48 * i), (_yview + 192) - (i * 16), o45_hux_roadDebris);
            
            break;
        
        case 26:
            obj = instance_create(_xview + screenWidth + 64, _yview + 64, o45_eCycle);
            break;
        
        case 27:
            obj = instance_create(_xview + screenWidth + 64, _yview + 176, o45_eCarBrown);
            break;
        
        case 29:
            for (var i = 0; i < 6; i++)
            {
                obj = instance_create(_xview + screenWidth + 64 + (48 * i), _yview + 128, o45_eRoller);
                obj.mode = 1;
            }
            
            break;
        
        case 31:
            for (var i = 0; i < 6; i++)
                obj = instance_create(_xview + screenWidth + 384, _yview + 72 + (i * 24), o45_hux_roadDebris);
            
            break;
        
        case 34:
            obj = instance_create(_xview + screenWidth + 64, _yview + 72, o45_hux_eSemi);
            break;
        
        case 35:
            for (var i = 0; i < 6; i++)
                obj = instance_create(_xview + screenWidth + 384 + (48 * i), (_yview + 208) - (i * 16), o45_hux_roadDebris);
            
            break;
        
        case 36:
            obj = instance_create(_xview + screenWidth + 64, _yview + 192, o45_eCycle);
            break;
        
        case 37:
            for (var i = 0; i < 6; i++)
                obj = instance_create(_xview + screenWidth + 384 + (48 * i), _yview + 128 + (i * 16), o45_hux_roadDebris);
            
            break;
        
        case 39:
            for (var i = 0; i < 6; i++)
            {
                obj = instance_create(_xview + screenWidth + 64 + (48 * i), _yview + 192, o45_eRoller);
                obj.mode = 1;
            }
            
            break;
        
        case 40:
            for (var i = 0; i < 6; i++)
            {
                obj = instance_create(_xview + screenWidth + 64 + (48 * i), _yview + 128, o45_eRoller);
                obj.mode = 1;
            }
            
            break;
        
        case 42:
            obj = instance_create(_xview + screenWidth + 64, _yview + 192, o45_eCycle);
            break;
        
        case 45:
            obj = instance_create(_xview + screenWidth + 64, _yview + 176, o45_eCarBrown);
            break;
        
        case 46:
            obj = instance_create(_xview + screenWidth + 64, _yview + 112, o45_eCarBrown);
            break;
        
        case 58:
            obj = instance_create(_xview + screenWidth + 64, _yview + 128, o45_eCycle);
            obj = instance_create(_xview + screenWidth + 256, _yview + 128, o45_eCycle);
            obj = instance_create(_xview + screenWidth + 64, _yview + 192, o45_eCycle);
            obj = instance_create(_xview + screenWidth + 256, _yview + 192, o45_eCycle);
            break;
        
        case 62:
            for (var i = 0; i < 6; i++)
                obj = instance_create(_xview + screenWidth + 384 + (48 * i), _yview + 192, o45_hux_roadDebris);
            
            break;
        
        case 65:
            for (var i = 0; i < 6; i++)
                obj = instance_create(_xview + screenWidth + 384 + (48 * i), _yview + 128, o45_hux_roadDebris);
            
            break;
        
        case 67:
            if (instance_exists(o45__EnemyRoad))
            {
                with (o45__EnemyRoad)
                {
                    if (x < (o45__Game.areaX - 448))
                        instance_destroy();
                    else
                        o45__Game.timer -= 120;
                }
            }
            
            break;
        
        case 69:
            with (o45__pHux)
                alarm[1] = 1;
            
            for (var j = 0; j < 4; j++)
            {
                for (var i = 0; i < 6; i++)
                    instance_create(_xview + 384 + (64 * i), (_yview - 16) + (64 * j), o45_ShmupBlack);
            }
            
            break;
        
        case 75:
            obj = instance_create(_xview + screenWidth + 64, _yview + 128, o45_eToad);
            obj.mode = 1;
            break;
    }
}
