event_inherited();

if (scr41_OnScreen(id))
{
    requestShortText = scrStringExt("spider_qs", "*", DIALOGUE_LENGTH, 0);
    
    if (global.mmObj.on)
    {
        if (global.mmObj.type == o41_Fly)
            requestShortText = scrStringExt("spider_qs_alt", "*", DIALOGUE_LENGTH, 0);
    }
}
