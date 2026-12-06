function scr19_StoreText()
{
    if (argument_count > 2)
        str = scrStringManual(argument[0], argument[2]);
    else
        str = scrString(argument[0]);
    
    var str = string_line_breaks(str, 10, 2);
    strStore[argument[1]] = str[0];
    strStore[argument[1] + 1] = str[1];
}
