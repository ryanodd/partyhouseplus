for (var i = 0; i < 2; i++)
{
    if (cardCount[i] < 3)
        continue;
    
    cardTime[i]++;
    
    if (cardTime[i] < 40)
        continue;
    
    if (!instance_exists(player[i]))
        continue;
    
    cardCount[i] = 0;
    cardTime[i] = 0;
    
    for (var j = 0; j < 3; j++)
        cardSlot[i][j] = UnknownEnum.Value_5;
    
    if (cardPower[i] == UnknownEnum.Value_5)
        continue;
    
    if (cardLv[i] == 0)
        scrSfx(soundPowerupWeak, 60);
    else
        scrSfx(soundPowerupStrong, 61);
    
    var _x = clamp(player[i].x, camera_get_view_x(view_get_camera(0)) + 80, (camera_get_view_x(view_get_camera(0)) + 384) - 80);
    var _y = player[i].y - 24;
    var _num = (cardPower[i] * 2) + cardLv[i];
    var fx = instance_create(_x, _y, o31_CardFx);
    fx.text = powerupText[_num];
    pic[i] = 1;
    tPic[i] = 60;
    
    if (global.g31_powerup[i][cardPower[i]] < (cardLv[i] + 1))
        global.g31_powerup[i][cardPower[i]] = cardLv[i] + 1;
    
    var cardLevel = cardLv[i] + 1;
    
    if (cardPower[i] == UnknownEnum.Value_0)
        global.g31_power1 += cardLevel;
    else if (cardPower[i] == UnknownEnum.Value_1)
        global.g31_power2 += cardLevel;
    else if (cardPower[i] == UnknownEnum.Value_2)
        global.g31_power3 += cardLevel;
    else if (cardPower[i] == UnknownEnum.Value_3)
        global.g31_power4 += cardLevel;
    else if (cardPower[i] == UnknownEnum.Value_4)
        global.g31_power5 += cardLevel;
    
    if (cardPower[i] == UnknownEnum.Value_0)
    {
        if (cardLv[i] == 0)
            player[i].tornadoState = max(1, player[i].tornadoState);
        else
            player[i].tornadoState = 2;
    }
    else if (cardPower[i] == UnknownEnum.Value_1)
    {
        if (cardLv[i] == 0)
            player[i].spreadState = max(1, player[i].spreadState);
        else
            player[i].spreadState = 2;
    }
    else if (cardPower[i] == UnknownEnum.Value_2)
    {
        if (cardLv[i] == 0)
        {
            playerLife[i]++;
        }
        else
        {
            playerLifeMax[i] = 4;
            playerLife[i]++;
        }
        
        playerLife[i] = min(playerLife[i], playerLifeMax[i]);
    }
    else if (cardPower[i] == UnknownEnum.Value_3)
    {
        if (cardLv[i] == 0)
        {
            with (player[i])
            {
                if (shieldCount < 2)
                {
                    shieldCount = 1;
                    
                    for (i = 0; i < 5; i++)
                    {
                        with (shield[i])
                            instance_destroy();
                        
                        shield[i] = -4;
                    }
                    
                    shield[0] = instance_create(x, y, o31_pShield);
                    shield[0].dad = id;
                    shield[0].sprite_index = sShield;
                }
            }
        }
        else
        {
            with (player[i])
            {
                shieldCount = 5;
                
                for (i = 0; i < 5; i++)
                {
                    with (shield[i])
                        instance_destroy();
                    
                    shield[i] = instance_create(x, y, o31_pShield);
                    shield[i].dad = id;
                    shield[i].sprite_index = sShield;
                }
            }
        }
    }
    else if (cardPower[i] == UnknownEnum.Value_4)
    {
        if (cardLv[i] == 0)
        {
            with (player[i])
            {
                if (optionState == 0)
                {
                    option = instance_create(x, y, o31_Option);
                    optionState = 1;
                    option.sprite_index = sOptionA;
                    
                    for (i = 0; i <= 20; i++)
                    {
                        xOption[i] = x;
                        yOption[i] = y;
                    }
                }
            }
        }
        else
        {
            with (player[i])
            {
                if (optionState < 2)
                {
                    if (optionState == 1)
                    {
                        with (option)
                            instance_destroy();
                        
                        option = -4;
                    }
                    
                    optionState = 2;
                    option = instance_create(x, y, o31_Option);
                    option.sprite_index = sOptionB;
                    
                    for (i = 0; i <= 20; i++)
                    {
                        xOption[i] = x;
                        yOption[i] = y;
                    }
                }
            }
        }
    }
    else
    {
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5
}
