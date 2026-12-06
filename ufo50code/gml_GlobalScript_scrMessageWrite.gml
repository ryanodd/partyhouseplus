function scrMessageWrite(arg0)
{
    timeToWrite = arg0;
    textMessageTimer++;
    
    if (textMessageTimer >= timeToWrite && textMessagePos < textMessageLength)
    {
        textMessagePos++;
        textMessageTimer = 0;
    }
    
    textMessagePart = "";
    
    for (tt = 1; tt <= textMessagePos; tt++)
        textMessagePart += string_char_at(textMessageFull, tt);
    
    return textMessagePart;
}
