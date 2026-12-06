function scrMessageSet(arg0)
{
    textMessageFull = arg0;
    textMessagePos = 1;
    textMessageTimer = 0;
    textMessageLength = string_length(textMessageFull);
    return true;
}
