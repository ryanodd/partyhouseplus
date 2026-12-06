function scrCrackCredit()
{
    if (!instance_exists(oLibrary))
        return -1;
    
    var text = instance_create_depth(-32, -32, 0, oTextCrack);
    text.style = argument[0];
    text.gnomeID = argument[1];
    var numLines = 0;
    
    for (var i = 3; i < argument_count; i++)
    {
        text.str[i - 3] = argument[i];
        numLines++;
    }
    
    text.y = oLibrary.cracktroTopY + oLibrary.cracktroHeight;
    
    if (text.style == STYLE_HEADER)
        _lineHeight = 16;
    else if (text.style == STYLE_MOSSMOUTH)
        _lineHeight = 16;
    else if (text.style == STYLE_CREDIT_MAIN)
        _lineHeight = 16;
    else
        _lineHeight = 8;
    
    oLibrary.cracktroHeight += (_lineHeight * numLines) + argument[2];
    return text;
}
