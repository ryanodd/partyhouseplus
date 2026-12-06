scrGetInput(cp);

if (textSoundBuffered)
{
    scrSfx(soundText, 10);
    textSoundBuffered = false;
}

switch (state)
{
    case STATE_LEVEL_GEN:
        event_user(0);
        break;
    
    case STATE_PLACE_TREASURES:
        event_user(1);
        break;
    
    case STATE_ENEMY_EVOLVE:
        event_user(2);
        break;
    
    case STATE_ENEMY_SPAWN:
        event_user(3);
        break;
    
    case STATE_CARD_SELECT:
        event_user(4);
        break;
    
    case STATE_CARD_USE:
        event_user(5);
        break;
    
    case STATE_CARD_EXECUTE:
        event_user(6);
        break;
    
    case STATE_EXPLODING:
        event_user(7);
        break;
    
    case STATE_CARD_COMPLETE:
        event_user(8);
        break;
    
    case STATE_ENEMY_HATCH:
        event_user(9);
        break;
    
    case STATE_BUY_SELECT:
        event_user(10);
        break;
    
    case STATE_GAME_OVER:
        event_user(11);
        break;
    
    case STATE_INTRO:
        event_user(12);
        break;
    
    case STATE_SCATTER:
        event_user(13);
        break;
    
    case STATE_PLAYER_HANDOFF:
        event_user(14);
        break;
    
    case STATE_2P_OVER:
        event_user(15);
        break;
    
    case STATE_JOB_SELECTION:
        scr20_JobSelection();
        break;
    
    case STATE_SEED_SELECTION:
        scr20_SeedSelection();
        break;
}

exit;

if (keyboard_check_pressed(ord("1")))
    treasure[cp] = TREASURE_MAX;

if (keyboard_check_pressed(ord("2")))
{
    for (var i = 0; i <= 6; i++)
        deck[cp][i].active = true;
}

if (keyboard_check_pressed(ord("3")))
{
    enemyPowers[ORANGE] = POWER_BODYGUARDS;
    enemyPowers[BLUE] = POWER_ANTI_TREASURE;
    enemyPowers[PURPLE] = POWER_ARMOR;
    
    with (o20_Enemy)
    {
        if (family == ORANGE)
            myPower = POWER_BODYGUARDS;
        
        if (family == BLUE)
            myPower = POWER_ANTI_TREASURE;
        
        if (family == PURPLE)
            myPower = POWER_ARMOR;
    }
}

if (keyboard_check_pressed(ord("4")))
{
    points[cp] += 9;
    
    if (points[cp] > POINT_GOAL)
        points[cp] = POINT_GOAL;
}

if (keyboard_check_pressed(ord("5")))
{
    if (turns < TURN_MAX)
        turns++;
}

if (keyboard_check_pressed(ord("6")))
{
    for (var i = 0; i < 7; i++)
    {
        with (deck[cp][i])
            instance_destroy();
        
        deck[cp][i] = scr20_CreateRandomCard(2, numPlayers);
    }
}
