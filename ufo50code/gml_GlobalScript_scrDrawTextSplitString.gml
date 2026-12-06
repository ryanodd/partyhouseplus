function scrDrawTextSplitString(arg0)
{
    var maxLen = 42;
    var maxLines = 3;
    var str = arg0;
    var splitStr = string_line_breaks(str, maxLen, maxLines);
    
    for (var i = 0; i < maxLines; i++)
        text.str[i] = splitStr[i];
    
    return 0;
}
