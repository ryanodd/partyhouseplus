function scr42_DefineLine(arg0, arg1, arg2, arg3, arg4)
{
    if (!verify(arg0))
        exit;
    
    var line = false;
    line[0][0] = arg0.x + arg1;
    line[0][1] = arg0.y + arg2;
    line[1][0] = arg0.x + arg3;
    line[1][1] = arg0.y + arg4;
    return line;
}
