function scr08_setDisplay(arg0)
{
    var _displaySet = arg0;
    
    switch (_displaySet)
    {
        case DISPLAY_ISABELL:
            scrSfx(soundHudIsabellLoop, 80, true);
            strDialogue[0] = "";
            strDialogue[1] = "";
            strDialogue[2] = "";
            strDialogue[3] = "";
            break;
        
        case DISPLAY_WAVE_START:
        case DISPLAY_BONUS_START:
            if (displayOn)
                scrSfx(soundHudWaveStart, 80);
            
            break;
        
        case DISPLAY_WAVE_RESULTS_OK:
        case DISPLAY_WAVE_RESULTS_0:
        case DISPLAY_WAVE_RESULTS_100:
            if (displayOn)
                scrSfx(soundHudWaveResults, 80);
            
            break;
        
        case DISPLAY_BONUS_LOSE:
            if (displayOn)
                scrSfx(soundHudBonusLose, 80);
            
            break;
        
        case DISPLAY_BONUS_WIN:
            if (displayOn)
                scrSfx(soundHudBonusWin, 80);
            
            break;
    }
    
    displayMode = _displaySet;
}
