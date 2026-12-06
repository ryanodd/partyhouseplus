function scrDrawTextInput(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var xx = arg0;
    var yy = arg1;
    var str = arg2;
    var p = arg3;
    var type = arg4;
    var center = arg5;
    var makeEven = false;
    
    if (p < 0 || p > 1)
        p = 0;
    
    if (type == 0)
        type = global.inputFocus;
    
    if (type == 2)
    {
        str = string_replace(str, "[U]", "{U}");
        str = string_replace(str, "[D]", "{D}");
        str = string_replace(str, "[L]", "{L}");
        str = string_replace(str, "[R]", "{R}");
    }
    
    if (center)
    {
        var width = 0;
        
        for (var pos = 1; pos <= string_length(str); pos++)
        {
            var char = string_char_at(str, pos);
            
            if (char == "{")
            {
                width += 8;
                pos++;
                var nextChar = string_char_at(str, pos + 1);
                
                if (nextChar == "}")
                    pos++;
            }
            else if (char == "[")
            {
                var code = -1;
                var nextChar = string_char_at(str, pos + 1);
                
                if (type == 2)
                {
                    if (nextChar == "U")
                        code = global.joyMap[p][0];
                    
                    if (nextChar == "D")
                        code = global.joyMap[p][1];
                    
                    if (nextChar == "L")
                        code = global.joyMap[p][2];
                    
                    if (nextChar == "R")
                        code = global.joyMap[p][3];
                    
                    if (nextChar == "1")
                        code = global.joyMap[p][4];
                    
                    if (nextChar == "2")
                        code = global.joyMap[p][5];
                    
                    if (nextChar == "S")
                        code = global.joyMap[p][6];
                    
                    if (nextChar == "E")
                        code = global.joyMap[p][6];
                    
                    if (code != -1)
                        width += global.JOY_ICON_WIDTH[scrGetJoyIndex(code)];
                }
                else
                {
                    if (nextChar == "U")
                        code = global.keyMap[p][0];
                    
                    if (nextChar == "D")
                        code = global.keyMap[p][1];
                    
                    if (nextChar == "L")
                        code = global.keyMap[p][2];
                    
                    if (nextChar == "R")
                        code = global.keyMap[p][3];
                    
                    if (nextChar == "1")
                        code = global.keyMap[p][4];
                    
                    if (nextChar == "2")
                        code = global.keyMap[p][5];
                    
                    if (nextChar == "S")
                        code = global.keyMap[p][6];
                    
                    if (nextChar == "E")
                        code = 27;
                    
                    if (nextChar == "e")
                        code = 13;
                    
                    if (nextChar == "F")
                        code = 112;
                    
                    if (code != -1)
                        width += global.KEY_ICON_WIDTH[code];
                }
                
                pos++;
                nextChar = string_char_at(str, pos + 1);
                
                if (nextChar == "]")
                    pos++;
            }
            else
            {
                width += 8;
            }
        }
        
        xx -= (width / 2);
        
        if ((center == 3 || center == 4) && (width % 16) != 0)
        {
            xx = floor(xx / 8) * 8;
            makeEven = true;
        }
        
        if (center == 2)
            xx = floor(xx / 8) * 8;
    }
    
    for (var pos = 1; pos <= string_length(str); pos++)
    {
        var char = string_char_at(str, pos);
        
        if (char == "{")
        {
            if (makeEven && center == 3)
            {
                draw_text(xx, yy, " ");
                xx += 8;
                makeEven = false;
            }
            
            var code = -1;
            var nextChar = string_char_at(str, pos + 1);
            
            if (nextChar == "U")
                code = 0;
            
            if (nextChar == "R")
                code = 1;
            
            if (nextChar == "D")
                code = 2;
            
            if (nextChar == "L")
                code = 3;
            
            if (nextChar == "1")
                code = 4;
            
            if (nextChar == "2")
                code = 5;
            
            if (nextChar == "S")
                code = 6;
            
            if (nextChar == "0")
                code = 7;
            
            if (code != -1)
            {
                draw_sprite_ext(sVirtualInputs, code, xx, yy, 1, 1, 0, draw_get_color(), 1);
                xx += 8;
            }
            
            pos++;
            nextChar = string_char_at(str, pos + 1);
            
            if (nextChar == "}")
                pos++;
            
            if (makeEven && center == 4)
            {
                draw_text(xx, yy, " ");
                xx += 8;
                makeEven = false;
            }
        }
        else if (char == "[")
        {
            if (makeEven && center == 3)
            {
                draw_text(xx, yy, " ");
                xx += 8;
                makeEven = false;
            }
            
            var code = -1;
            var nextChar = string_char_at(str, pos + 1);
            
            if (type == 2)
            {
                if (nextChar == "U")
                    code = global.joyMap[p][0];
                
                if (nextChar == "D")
                    code = global.joyMap[p][1];
                
                if (nextChar == "L")
                    code = global.joyMap[p][2];
                
                if (nextChar == "R")
                    code = global.joyMap[p][3];
                
                if (nextChar == "1")
                    code = global.joyMap[p][4];
                
                if (nextChar == "2")
                    code = global.joyMap[p][5];
                
                if (nextChar == "S")
                    code = global.joyMap[p][6];
                
                if (nextChar == "E")
                    code = global.joyMap[p][6];
                
                if (code != -1)
                {
                    scrDrawJoyIcon(xx, yy, code, p);
                    xx += global.JOY_ICON_WIDTH[scrGetJoyIndex(code)];
                }
            }
            else
            {
                if (nextChar == "U")
                    code = global.keyMap[p][0];
                
                if (nextChar == "D")
                    code = global.keyMap[p][1];
                
                if (nextChar == "L")
                    code = global.keyMap[p][2];
                
                if (nextChar == "R")
                    code = global.keyMap[p][3];
                
                if (nextChar == "1")
                    code = global.keyMap[p][4];
                
                if (nextChar == "2")
                    code = global.keyMap[p][5];
                
                if (nextChar == "S")
                    code = global.keyMap[p][6];
                
                if (nextChar == "E")
                    code = 27;
                
                if (nextChar == "e")
                    code = 13;
                
                if (nextChar == "F")
                    code = 112;
                
                if (code != -1)
                {
                    scrDrawKeyIcon(xx, yy, code);
                    xx += global.KEY_ICON_WIDTH[code];
                }
            }
            
            pos++;
            nextChar = string_char_at(str, pos + 1);
            
            if (nextChar == "]")
                pos++;
            
            if (makeEven && center == 4)
            {
                draw_text(xx, yy, " ");
                xx += 8;
                makeEven = false;
            }
        }
        else
        {
            draw_text(xx, yy, char);
            xx += 8;
        }
    }
    
    return true;
}
