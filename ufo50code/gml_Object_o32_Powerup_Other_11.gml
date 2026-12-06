if (collected)
    exit;

collected = true;

with (o32_Mas)
{
    statePortrait = PORTRAIT_POWERUP;
    tPortrait = 0;
}

switch (powerupType)
{
    case TYPE_TIME_EXTEND:
        with (o32_Mas)
        {
            var _secondsToAdd = TIMER_BONUS_CRATE;
            generalTimer = max(generalTimer - (60 * _secondsToAdd), 0);
            event_user(USER_UPDATE_HUD_TIMER);
        }
        
        break;
    
    case TYPE_INVINCIBILITY:
        with (o32_Player)
            life = lifeMax;
        
        break;
}
