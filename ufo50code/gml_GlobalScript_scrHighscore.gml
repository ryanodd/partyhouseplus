function scrHighscore(arg0, arg1, arg2)
{
    if (global.cheatedNoSave || inRecordOrPlayback())
        return false;
    
    var hscore = instance_create_depth(x, y, 0, oHighscore);
    hscore.game = arg0;
    hscore.newScore[0] = arg1;
    hscore.newScore[1] = arg2;
    return true;
}
