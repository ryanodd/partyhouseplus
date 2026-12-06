function scr48_MessageLocal(arg0, arg1)
{
    var str;
    
    if (arg0 == "meta")
        str = scrStringManual("game_meta_message_48", 0);
    else
        str = scrStringExt(arg0, arg1, MESSAGE_MAX, 0);
    
    scrMessageSet(str);
    scrMessageInsertBreaks(MESSAGE_LINE_LENGTH * 8);
}
