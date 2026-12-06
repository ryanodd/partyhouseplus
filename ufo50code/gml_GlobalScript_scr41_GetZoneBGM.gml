function scr41_GetZoneBGM()
{
    if (!verify(o41_Game))
        return 0;
    
    var _currZone = scr41_GetZone();
    
    if (_currZone == ZONE_LOWER_BOOKCASE)
        _zoneBGM = bgm41_micro01;
    else if (_currZone == ZONE_UPPER_BOOKCASE)
        _zoneBGM = bgm41_micro01;
    else if (_currZone == ZONE_MOLD)
        _zoneBGM = bgm41_micro01;
    else if (_currZone == ZONE_SNOW_GLOBE)
        _zoneBGM = bgm41_micro01;
    else if (_currZone == ZONE_WEST_CARPET)
        _zoneBGM = bgm41_micro02;
    else if (_currZone == ZONE_EAST_CARPET)
        _zoneBGM = bgm41_micro02;
    else if (_currZone == ZONE_SHELF)
        _zoneBGM = bgm41_micro03;
    else if (_currZone == ZONE_CLOCK)
        _zoneBGM = bgm41_micro03;
    else if (_currZone == ZONE_WEST_LAMP)
        _zoneBGM = bgm41_micro03;
    else if (_currZone == ZONE_EAST_LAMP)
        _zoneBGM = bgm41_micro03;
    else if (_currZone == ZONE_DOORKNOB)
        _zoneBGM = bgm41_micro04;
    else if (_currZone == ZONE_LEFT_POT)
        _zoneBGM = bgm41_micro05;
    else if (_currZone == ZONE_RIGHT_POT)
        _zoneBGM = bgm41_micro05;
    else if (_currZone == ZONE_POT_OUTSIDE)
        _zoneBGM = bgm41_micro05;
    else
        _zoneBGM = bgm41_micro01;
    
    return _zoneBGM;
}
