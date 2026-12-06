if (libraryBgmDelay > 0)
    libraryBgmDelay--;

if (!libraryBgmPlaying)
{
    var _inLibraryTitle = false;
    var _inLibraryProfile = false;
    var _inLibraryGames = false;
    
    with (oLibrary)
    {
        if (state == STATE_LOGO)
            _inLibraryTitle = true;
        else if (state == STATE_PROFILE)
            _inLibraryProfile = true;
        else if (state == STATE_GAMES)
            _inLibraryGames = true;
        
        if (_inLibraryGames)
        {
            if (substate == SUB_GAME_CHOSEN || substate == SUB_GAME_OPEN || substate == SUB_GAME_DUST_OFF)
                _inLibraryGames = false;
        }
    }
    
    if (_inLibraryTitle || _inLibraryProfile || _inLibraryGames)
    {
        if (libraryBgmDelay > 0 && (_inLibraryProfile || _inLibraryGames))
            exit;
        
        lerpRatioGarden = 0;
        lerpRatioTerminal = 0;
        lerpRatioInfinity = 0;
        gainLibraryNormal = 1;
        gainLibraryGarden = 0;
        gainLibraryInfinity = 0;
        
        if (_inLibraryGames)
        {
            if (global.libraryBG == 7)
            {
                lerpRatioInfinity = 1;
                gainLibraryNormal = 0;
                gainLibraryInfinity = 1;
            }
            else if (global.selSort == global.SORT_PET)
            {
                lerpRatioGarden = 1;
                gainLibraryNormal = 0;
                gainLibraryGarden = 1;
            }
        }
        
        if (audio_is_playing(bgmLibraryNormal))
            audio_stop_sound(bgmLibraryNormal);
        
        if (audio_is_playing(bgmLibraryGarden))
            audio_stop_sound(bgmLibraryGarden);
        
        if (audio_is_playing(bgmLibraryInfinity))
            audio_stop_sound(bgmLibraryInfinity);
        
        bgmLibraryNormal = audio_play_sound(bgm00_libraryNormal, 100, true, gainLibraryNormal);
        bgmLibraryGarden = audio_play_sound(bgm00_libraryGarden, 100, true, gainLibraryGarden);
        bgmLibraryInfinity = audio_play_sound(bgm00_libraryInfinity, 100, true, gainLibraryInfinity);
        libraryBgmPlaying = true;
    }
    
    exit;
}

var _profileOpen = global.currFile >= 1 && global.currFile <= global.NUM_PROFILES;
var _inPauseMenu = false;
var _inTerminal = false;
var _inInfinity = false;
var _inGarden = false;

with (oPauseMenu)
{
    _inPauseMenu = true;
    
    if (state == STATE_TERMINAL)
        _inTerminal = true;
}

if (global.libraryBG == 7 && _profileOpen)
    _inInfinity = true;

if (global.selSort == global.SORT_PET && _profileOpen && !_inPauseMenu && !_inInfinity)
    _inGarden = true;

var _lerpRatioTerminalPrev = lerpRatioTerminal;
var _lerpRatioGardenPrev = lerpRatioGarden;
var _lerpRatioInfinityPrev = lerpRatioInfinity;

if (_inTerminal)
{
    if (lerpRatioTerminal < 1)
        lerpRatioTerminal += (1 / XFADE_TO_TERMINAL_SPEED);
}
else if (lerpRatioTerminal > 0)
{
    lerpRatioTerminal -= (1 / XFADE_FROM_TERMINAL_SPEED);
}

if (_inInfinity)
{
    if (lerpRatioInfinity < 1)
        lerpRatioInfinity += (1 / XFADE_TO_INFITIY_SPEED);
}
else if (lerpRatioInfinity > 0)
{
    lerpRatioInfinity -= (1 / XFADE_FROM_INFITIY_SPEED);
}

if (_inGarden)
{
    if (lerpRatioGarden < 1)
        lerpRatioGarden += (1 / XFADE_TO_GARDEN_SPEED);
}
else if (lerpRatioGarden > 0)
{
    lerpRatioGarden -= (1 / XFADE_FROM_GARDEN_SPEED);
}

if (lerpRatioTerminal != _lerpRatioTerminalPrev || lerpRatioGarden != _lerpRatioGardenPrev || lerpRatioInfinity != _lerpRatioInfinityPrev)
{
    lerpRatioTerminal = abs(clamp(lerpRatioTerminal, 0, 1));
    lerpRatioGarden = abs(clamp(lerpRatioGarden, 0, 1));
    lerpRatioInfinity = abs(clamp(lerpRatioInfinity, 0, 1));
    var _gainSetNormal = 1;
    var _gainSetGarden = 1;
    var _gainSetInfinity = 1;
    _gainSetNormal *= (1 - lerpRatioTerminal);
    _gainSetGarden *= (1 - lerpRatioTerminal);
    _gainSetInfinity *= (1 - lerpRatioTerminal);
    var _gainAngle = lerpRatioGarden * 90;
    _gainSetNormal *= lengthdir_y(1, 270 + _gainAngle);
    _gainSetGarden *= lengthdir_y(1, 180 + _gainAngle);
    _gainAngle = lerpRatioInfinity * 90;
    _gainSetNormal *= lengthdir_y(1, 270 + _gainAngle);
    _gainSetInfinity *= lengthdir_y(1, 180 + _gainAngle);
    gainLibraryNormal = abs(clamp(_gainSetNormal, 0, 1));
    gainLibraryGarden = abs(clamp(_gainSetGarden, 0, 1));
    gainLibraryInfinity = abs(clamp(_gainSetInfinity, 0, 1));
    var _fadeTime = 0.001;
    
    if (audio_is_playing(bgmLibraryNormal))
        audio_sound_gain(bgmLibraryNormal, gainLibraryNormal, _fadeTime);
    
    if (audio_is_playing(bgmLibraryGarden))
        audio_sound_gain(bgmLibraryGarden, gainLibraryGarden, _fadeTime);
    
    if (audio_is_playing(bgmLibraryInfinity))
        audio_sound_gain(bgmLibraryInfinity, gainLibraryInfinity, _fadeTime);
}
