function inRecordOrPlayback()
{
    if (global.attractMode || global.INPUT_RECORD)
        return true;
    else
        return false;
}
