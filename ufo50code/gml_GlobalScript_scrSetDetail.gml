function scrSetDetail(arg0, arg1)
{
    if (arg0 < 1 || arg0 > global.NUM_GAME_DETAILS)
        return false;
    
    scrWriteStringManual(0, "detailValue" + string(arg0) + string(global.currGameID), string(arg1));
    return true;
}
