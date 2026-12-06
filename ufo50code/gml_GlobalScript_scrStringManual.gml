function scrStringManual(arg0, arg1)
{
    var str = "";
    var lim = 0;
    var wl = 0;
    var wc = 0;
    
    if (arg1 == 0)
    {
        var first5Chars = string_copy(arg0, 1, 5);
        var isMeta;
        
        if (first5Chars == "game_" || first5Chars == "hint_")
            isMeta = true;
        else
            isMeta = false;
        
        if (!isMeta)
        {
            if (is_undefined(global.TEXT_LIBRARY))
            {
                str = "DATA STRUCTURE NOT FOUND!";
            }
            else
            {
                str = variable_struct_get(global.TEXT_LIBRARY, arg0);
                var possibleLimit = variable_struct_get(global.TEXT_LIBRARY, arg0 + "_lim");
                
                if (!is_undefined(possibleLimit) && !is_undefined(str))
                {
                    lim = real(possibleLimit);
                    
                    if (lim > 0)
                        str = string_copy(str, 1, lim);
                }
                
                var numLines = variable_struct_get(global.TEXT_LIBRARY, arg0 + "_wl");
                
                if (is_undefined(numLines))
                    numLines = struct_get_from_hash(global.TEXT_LIBRARY, variable_get_hash("default_wl"));
                
                var charsPerLine = variable_struct_get(global.TEXT_LIBRARY, arg0 + "_wc");
                
                if (is_undefined(charsPerLine))
                    charsPerLine = struct_get_from_hash(global.TEXT_LIBRARY, variable_get_hash("default_wc"));
                
                if (!is_undefined(numLines) && !is_undefined(charsPerLine) && !is_undefined(str))
                {
                    wl = real(numLines);
                    wc = real(charsPerLine);
                    
                    if (wl > 0 && wc > 0)
                    {
                        var split = string_line_breaks(str, wc, wl);
                        lim = 0;
                        
                        for (var i = 0; i < wl; i++)
                            lim += (string_length(split[i]) + 1);
                        
                        if (lim > 0)
                            str = string_copy(str, 1, lim);
                    }
                }
            }
        }
        else if (is_undefined(global.TEXT_META))
        {
            str = "DATA STRUCTURE NOT FOUND!";
        }
        else
        {
            str = variable_struct_get(global.TEXT_META, arg0);
            var possibleLimit = variable_struct_get(global.TEXT_META, arg0 + "_lim");
            
            if (!is_undefined(possibleLimit) && !is_undefined(str))
            {
                lim = real(possibleLimit);
                
                if (lim > 0)
                    str = string_copy(str, 1, lim);
            }
            
            var numLines = variable_struct_get(global.TEXT_META, arg0 + "_wl");
            
            if (is_undefined(numLines))
                numLines = struct_get_from_hash(global.TEXT_META, variable_get_hash("default_wl"));
            
            var charsPerLine = variable_struct_get(global.TEXT_META, arg0 + "_wc");
            
            if (is_undefined(charsPerLine))
                charsPerLine = struct_get_from_hash(global.TEXT_META, variable_get_hash("default_wc"));
            
            if (!is_undefined(numLines) && !is_undefined(charsPerLine) && !is_undefined(str))
            {
                wl = real(numLines);
                wc = real(charsPerLine);
                
                if (wl > 0 && wc > 0)
                {
                    var split = string_line_breaks(str, wc, wl);
                    lim = 0;
                    
                    for (var i = 0; i < wl; i++)
                        lim += (string_length(split[i]) + 1);
                    
                    if (lim > 0)
                        str = string_copy(str, 1, lim);
                }
            }
        }
    }
    else if (arg1 >= 1 && arg1 <= global.NUM_GAMES)
    {
        if (is_undefined(global.TEXT_GAME[arg1]))
        {
            str = "DATA STRUCTURE NOT FOUND!";
        }
        else
        {
            str = variable_struct_get(@@array_get@@(global.TEXT_GAME, arg1), arg0);
            var possibleLimit = variable_struct_get(@@array_get@@(global.TEXT_GAME, arg1), arg0 + "_lim");
            
            if (!is_undefined(possibleLimit) && !is_undefined(str))
            {
                lim = real(possibleLimit);
                
                if (lim > 0)
                    str = string_copy(str, 1, lim);
            }
            
            var numLines = variable_struct_get(@@array_get@@(global.TEXT_GAME, arg1), arg0 + "_wl");
            
            if (is_undefined(numLines))
                numLines = struct_get_from_hash(@@array_get@@(global.TEXT_GAME, arg1), variable_get_hash("default_wl"));
            
            var charsPerLine = variable_struct_get(@@array_get@@(global.TEXT_GAME, arg1), arg0 + "_wc");
            
            if (is_undefined(charsPerLine))
                charsPerLine = struct_get_from_hash(@@array_get@@(global.TEXT_GAME, arg1), variable_get_hash("default_wc"));
            
            if (!is_undefined(numLines) && !is_undefined(charsPerLine) && !is_undefined(str))
            {
                if (global.language != global.LANG_JAPANESE)
                {
                    wl = real(numLines);
                    wc = real(charsPerLine);
                    
                    if (wl > 0 && wc > 0)
                    {
                        var split = string_line_breaks(str, wc, wl);
                        lim = 0;
                        
                        for (var i = 0; i < wl; i++)
                            lim += (string_length(split[i]) + 1);
                        
                        if (lim > 0)
                            str = string_copy(str, 1, lim);
                    }
                }
            }
        }
    }
    else
    {
        str = "STRING NOT FOUND! BAD GAME ID!";
    }
    
    if (is_undefined(str))
    {
        return global.EXTERNAL_TEXT_ERROR;
    }
    else
    {
        str = string_replace_all(str, "　", " ");
        str = string_replace_all(str, "§", "\"");
        return str;
    }
}
