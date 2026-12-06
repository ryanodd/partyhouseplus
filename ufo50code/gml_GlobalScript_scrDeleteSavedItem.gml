function scrDeleteSavedItem(arg0)
{
    if (global.cheatedNoSave || inRecordOrPlayback())
        return false;
    
    global.needToSaveProfile = true;
    var _key = "game" + string(global.currGameID) + "_" + string(arg0);
    struct_remove(global.currProfileSaveData, _key);
    return true;
}
