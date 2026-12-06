function scr42_Message(arg0, arg1, arg2, arg3, arg4)
{
    var msg = instance_create(-32, -32, o42_Message);
    
    with (msg)
    {
        message = arg0;
        yPos = arg1;
        frameLife = arg2;
        fontType = arg3;
        fontColor = arg4;
    }
    
    return msg;
}
