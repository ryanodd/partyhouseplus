function scr19_BGText(arg0)
{
    var str = scrString(arg0);
    str = string_line_breaks(str, 36, 0);
    textBoxLines = min(array_length(str), 4);
    return str;
}
