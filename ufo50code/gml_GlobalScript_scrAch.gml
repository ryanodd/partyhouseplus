function scrAch(arg0)
{
    var _ach = arg0;
    var _achAwarded = false;
    
    if (global.cheatedNoSave && _ach != global.ACH_TERMINAL)
        return false;
    
    if (global.attractMode)
        return false;
    
    if (global.arcadeCabinetMode)
        return false;
    
    if (global.ach[_ach] == 0)
    {
        global.ach[_ach] = 1;
        _achAwarded = true;
    }
    
    trace("Attempting to set Steam achievement...", _ach);
    
    if (global.steamReady)
    {
        var _achSteamID = scrGetSteamAchID(_ach);
        
        if (_achSteamID != "")
        {
            if (!steam_get_achievement(_achSteamID))
            {
                trace("Set Steam achievement!", _achSteamID);
                steam_set_achievement(_achSteamID);
            }
        }
    }
    
    return _achAwarded;
}
