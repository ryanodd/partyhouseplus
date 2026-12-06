var _player = nPlayer;

if (optionState > 0)
{
    optionState = 0;
    
    with (option)
        instance_destroy();
    
    option = -4;
}

if (shieldCount > 0)
{
    shieldCount = 0;
    
    for (var i = 0; i < 5; i++)
    {
        with (shield[i])
            instance_destroy();
        
        shield[i] = -4;
    }
}

with (o31_Mas)
{
    if (global.g31_life[_player] > 0)
    {
        cameraFreeze[_player] = true;
        cameraMode = UnknownEnum.Value_0;
    }
    
    var i;
    
    for (i = 0; i < 3; i++)
        cardSlot[_player][i] = UnknownEnum.Value_5;
    
    cardCount[_player] = 0;
    cardTime[_player] = 0;
    cardPower[_player] = 0;
    playerLifeMax[i] = 3;
    
    for (i = 0; i < 5; i++)
        global.g31_powerup[_player][i] = 0;
}

damaged = 2;
visible = false;
state = STATE_DEAD;

enum UnknownEnum
{
    Value_0,
    Value_5 = 5
}
