event_inherited();

if (global.mmObj.type == o41_MoldokEye)
{
    if (is_array(requestShortText))
    {
        requestShortText = false;
        requestShortText = scrStringExt("moldok_eye4_qs_alt", "*", DIALOGUE_LENGTH, 0);
    }
}
else
{
    requestShortText = requestText;
}
