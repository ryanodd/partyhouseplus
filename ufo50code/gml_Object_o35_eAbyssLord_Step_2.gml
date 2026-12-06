if (state != UnknownEnum.Value_m99 && hp <= 0)
{
    state = UnknownEnum.Value_m99;
    deathSoundBuffered = true;
    
    if (fightMode == 4)
        muteBGM();
}
else if (state == UnknownEnum.Value_m99)
{
    isVanishing++;
    
    if (isVanishing > deathTime)
        instance_destroy();
    else if ((isVanishing % 8) < 4)
        visible = false;
    else
        visible = true;
}

enum UnknownEnum
{
    Value_m99 = -99
}
