function scr39_SplitString(arg0)
{
    var str = arg0;
    
    if (global.language == global.LANG_JAPANESE)
        str = string_line_breaks(str, 30, 3);
    else
        str = string_line_breaks(str, 45, 3);
    
    if (verify(o39__Game))
    {
        o39__Game.str1 = str[0];
        o39__Game.str2 = str[1];
        o39__Game.str3 = str[2];
    }
    
    return 0;
}
