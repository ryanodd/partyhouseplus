if (subState == 0)
{
    subState = 1;
    
    if (game == 1)
        scrResetSpeedRun();
    
    inputPlayer = 1;
    
    if ((numPlayers == 1 && playMode != DEMO) || (numPlayers == 2 && playMode == COOP))
        scrSaveGame(0);
    
    with (o43_Draftable)
        instance_destroy();
    
    with (o43_Coach)
        visible = true;
    
    with (o43_Bumper)
        visible = true;
    
    with (o43_Bumper2)
        visible = true;
    
    if (playMode != DEMO)
    {
        chars[athlete[1]][PLAYED] = true;
        chars[athlete[2]][PLAYED] = true;
        chars[athlete[3]][PLAYED] = true;
        chars[athlete[4]][PLAYED] = true;
    }
    
    charsUsed[athlete[1]] = true;
    charsUsed[athlete[2]] = true;
    
    if (numPlayers == 2 && playMode == VS)
    {
        charsUsed[athlete[3]] = true;
        charsUsed[athlete[4]] = true;
    }
    
    a1 = -4;
    a2 = -4;
    a3 = -4;
    a4 = -4;
    a1 = instance_create(64, 96, o43_Athlete);
    
    if (verify(a1))
    {
        a1.controller = 1;
        a1.team = 1;
        a1.special = 0;
        a1.sprite_index = chars[athlete[1]][SPRITE];
        a1.SPECIAL_THROW = chars[athlete[1]][ST];
        a1.SPECIAL_ACTION = chars[athlete[1]][SA];
        a1.SPECIAL_TRAIT = chars[athlete[1]][TRAIT];
        a1.charID = athlete[1];
    }
    
    a2 = instance_create(64, 160, o43_Athlete);
    
    if (verify(a2))
    {
        if (numPlayers == 2 && playMode == COOP)
            a2.controller = 2;
        else
            a2.controller = 0;
        
        a2.team = 1;
        a2.special = 0;
        a2.sprite_index = chars[athlete[2]][SPRITE];
        a2.SPECIAL_THROW = chars[athlete[2]][ST];
        a2.SPECIAL_ACTION = chars[athlete[2]][SA];
        a2.SPECIAL_TRAIT = chars[athlete[2]][TRAIT];
        a2.charID = athlete[2];
    }
    
    a3 = instance_create(320, 96, o43_Athlete);
    
    if (verify(a3))
    {
        if (numPlayers == 2 && playMode == VS)
            a3.controller = 2;
        else
            a3.controller = 0;
        
        a3.team = 2;
        a3.special = 0;
        a3.sprite_index = chars[athlete[3]][SPRITE];
        a3.SPECIAL_THROW = chars[athlete[3]][ST];
        a3.SPECIAL_ACTION = chars[athlete[3]][SA];
        a3.SPECIAL_TRAIT = chars[athlete[3]][TRAIT];
        a3.charID = athlete[3];
    }
    
    a4 = instance_create(320, 160, o43_Athlete);
    
    if (verify(a4))
    {
        a4.controller = 0;
        a4.team = 2;
        a4.sprite_index = chars[athlete[4]][SPRITE];
        a4.SPECIAL_THROW = chars[athlete[4]][ST];
        a4.SPECIAL_ACTION = chars[athlete[4]][SA];
        a4.SPECIAL_TRAIT = chars[athlete[4]][TRAIT];
        a4.charID = athlete[4];
    }
    
    favor[1] = false;
    favor[2] = false;
    
    with (o43_Athlete)
    {
        if (SPECIAL_TRAIT == TRAIT_PICKUP_FASTER || SPECIAL_TRAIT == TRAIT_ROBOT)
            PICKUP_TIME = 12;
        
        if (SPECIAL_TRAIT == TRAIT_JUMP_HIGHER || SPECIAL_TRAIT == TRAIT_MONKEY)
        {
            AIR_TIME = 43;
            JUMP_HEIGHT = 50;
            JUMP_COOL_DOWN_TIME = 0;
            CROUCH_TIME = 0;
        }
        
        if (SPECIAL_TRAIT == TRAIT_CHARGE_FASTER || SPECIAL_TRAIT == TRAIT_ROBOT)
        {
            THROW_CHARGE_TIME_4 = 22;
            THROW_CHARGE_TIME_3 = 18;
            THROW_CHARGE_TIME_2 = 14;
            THROW_CHARGE_TIME_1 = 10;
        }
        
        if (SPECIAL_TRAIT == TRAIT_STANDUP_FASTER)
            KNOCKDOWN_TIME = 25;
        
        if (SPECIAL_TRAIT == TRAIT_RUN_FASTER || SPECIAL_TRAIT == TRAIT_MONKEY)
            MOVE_MAX_SPEED = 1.5;
        
        if (SPECIAL_TRAIT == TRAIT_FAVOR)
            other.favor[team] = true;
    }
    
    if (playMode == DEMO)
    {
        with (o43_Athlete)
            controller = 0;
    }
    
    if ((game == 1 && numPlayers == 1) || (game == 1 && playMode == COOP) || (numPlayers == 2 && playMode == VS && scrChoose(1, 4) >= 2))
    {
        bagsInPlay = 0;
    }
    else
    {
        var beanbag1 = instance_create(160, scrChoose(96, 104, 112, 120, 128, 136, 144, 152, 160), o43_Beanbag);
        
        if (verify(beanbag1) && favor[2])
        {
            beanbag1.x += 32;
            beanbag1.aX += 32;
        }
        
        var beanbag2 = instance_create(224, scrChoose(96, 104, 112, 120, 128, 136, 144, 152, 160), o43_Beanbag);
        
        if (verify(beanbag1) && favor[1])
        {
            beanbag2.x -= 32;
            beanbag2.aX -= 32;
        }
        
        bagsInPlay = 2;
    }
    
    pointScore[1] = 0;
    pointScore[2] = 0;
    
    if (playMode == DEMO)
        POINT_GOAL = 999;
    
    tScoreBlink[1] = 0;
    tScoreBlink[2] = 0;
    matchTimer = 0;
    shotClock = 0;
    victor = 0;
    
    if (playMode == DEMO)
    {
        with (o43_Athlete)
            AILevel = 2;
    }
    else if (game == 1)
    {
        with (o43_Athlete)
            AILevel = 0;
    }
    else if (game == 2)
    {
        with (o43_Athlete)
            AILevel = 1;
    }
    else
    {
        with (o43_Athlete)
            AILevel = 2;
    }
    
    futureState = STATE_PRE_MATCH;
}
