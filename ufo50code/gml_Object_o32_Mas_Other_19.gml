var _full = ceil(dayLength * 60);
displayTimer = ceil((1 - (generalTimer / (3600 * dayLength))) * _full);
displayTimer = clamp(displayTimer, 0, _full);
displayTimer = abs(displayTimer);

if (displayTimer != displayTimerPrev)
{
    if (displayTimer < displayTimerPrev && (displayTimer == 9 || displayTimer == 6 || displayTimer == 3))
        scrSfx(soundTimeWarn, 70, false, false);
    
    displayTimerPrev = displayTimer;
}
