function scr42_DefineRect(arg0, arg1, arg2, arg3, arg4)
{
    if (!verify(arg0))
        exit;
    
    var rect = false;
    
    if (arg0.faceDirection == RIGHT && GRAVITY > 0)
    {
        rect[0][0] = arg0.x + arg1;
        rect[0][1] = arg0.y + arg2;
        rect[1][0] = arg0.x + arg3;
        rect[1][1] = arg0.y + arg4;
    }
    else if (arg0.faceDirection == LEFT && GRAVITY > 0)
    {
        rect[0][0] = arg0.x - arg3;
        rect[0][1] = arg0.y + arg2;
        rect[1][0] = arg0.x - arg1;
        rect[1][1] = arg0.y + arg4;
    }
    else if (arg0.faceDirection == RIGHT && GRAVITY < 0)
    {
        rect[0][0] = arg0.x + arg1;
        rect[0][1] = arg0.y - arg4;
        rect[1][0] = arg0.x + arg3;
        rect[1][1] = arg0.y - arg2;
    }
    else if (arg0.faceDirection == LEFT && GRAVITY < 0)
    {
        rect[0][0] = arg0.x - arg3;
        rect[0][1] = arg0.y - arg4;
        rect[1][0] = arg0.x - arg1;
        rect[1][1] = arg0.y - arg2;
    }
    
    return rect;
}
