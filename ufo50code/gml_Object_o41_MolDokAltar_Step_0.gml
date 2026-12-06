event_inherited();

if (global.mmObj.type != o41_MoldokBook)
{
    requestText = false;
    requestText = scrStringExt("moldok_altar_q1", "*", DIALOGUE_LENGTH, 0);
    requestShortText = requestText;
}
else
{
    requestText = false;
    requestText = scrStringExt("moldok_altar_q1alt", "*", DIALOGUE_LENGTH, 0);
    requestShortText = requestText;
}
