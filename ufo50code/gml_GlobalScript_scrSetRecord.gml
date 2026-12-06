function scrSetRecord(arg0, arg1)
{
    if (arg0)
        scrWriteStringManual(0, "postGoldRecord" + string(global.currGameID), arg1);
    else
        scrWriteStringManual(0, "preGoldRecord" + string(global.currGameID), arg1);
    
    return true;
}
