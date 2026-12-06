function scr41_CutAdd(arg0, arg1, arg2, arg3)
{
    var i;
    
    if (is_array(cutDialogue))
        i = array_length(cutDialogue);
    else
        i = 0;
    
    cutDialogue[i][DIALOGUE_SPEAKER] = arg0;
    
    if (arg1 != -4)
        cutDialogue[i][DIALOGUE_CONTENT] = scrStringExt(arg1, "*", DIALOGUE_LENGTH, 0);
    else
        cutDialogue[i][DIALOGUE_CONTENT] = "";
    
    if (arg2 != -4)
        cutDialogue[i][DIALOGUE_COLOR] = arg2;
    else
        cutDialogue[i][DIALOGUE_COLOR] = 16777215;
    
    if (arg3 != -4)
        cutDialogue[i][DIALOGUE_EVENT] = arg3;
    else
        cutDialogue[i][DIALOGUE_EVENT] = false;
    
    return i;
}
