if (animState == UnknownEnum.Value_16 && deathBounce == 2)
{
    if (!deathSoundTrig)
    {
        var _deathSound = -4;
        
        with (o09__Game)
            _deathSound = soundEnemyDie[other.type];
        
        if (_deathSound != -4)
        {
            var _pri = 60;
            
            if (type == ENEMY_BOMBER || type == ENEMY_UFO)
                _pri = 50;
            
            scrSfx(_deathSound, _pri, false, false);
        }
        
        deathSoundTrig = true;
    }
    
    blinkToggle = !blinkToggle;
}

alarm[11] = blinkTime;

enum UnknownEnum
{
    Value_16 = 16
}
