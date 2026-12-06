if (!verify(card))
{
    futureState = STATE_CARD_SELECT;
    exit;
}

replenishing = false;

if (instance_number(o20_EnemyShard) > 0)
    exit;

var sprayDeadEnd = false;

if (card.name == "SPRAY")
{
    sprayDeadEnd = true;
    
    for (var g = 0; g <= 5; g++)
    {
        for (var h = 0; h <= 4; h++)
        {
            if (!scr20_GetBoardCount(PIECE_SPRAY, g, h) && !scr20_GetBoardCount(PIECE_ENEMY, g, h) && !scr20_GetBoardCount(PIECE_HOLE, g, h))
                sprayDeadEnd = false;
        }
    }
}

if (sprayDeadEnd)
    useNumber++;

useNumber++;

if (useNumber <= card.numUses)
{
    prevSelectionX = bSelectorX;
    prevSelectionY = bSelectorY;
    futureState = STATE_CARD_USE;
    exit;
}

card.active = false;

if (changedElevation)
{
    for (var i = 0; i < 7; i++)
    {
        if (deck[cp][i].name == "ENGAGE")
            deck[cp][i].active = true;
    }
}

if (killThisTurn)
{
    for (var i = 0; i < 7; i++)
    {
        if (deck[cp][i].name == "MANEUVER")
            deck[cp][i].active = true;
    }
}

if (card.category != CARD_RELOAD)
    deck[cp][7].active = true;

if (instance_number(o20_Hunter) == 0 && numPlayers == 1)
{
    futureState = STATE_GAME_OVER;
    exit;
}

if (points[cp] >= POINT_GOAL && numPlayers == 1)
{
    futureState = STATE_GAME_OVER;
    exit;
}

if (points[cp] >= POINT_GOAL_2P && numPlayers == 2)
{
    var playerExists = false;
    
    with (o20_Hunter)
    {
        if (controller == other.cp)
            playerExists = true;
    }
    
    if (playerExists)
    {
        futureState = STATE_2P_OVER;
        exit;
    }
}

scr20_EnemyFXOngoing();

if (numPlayers == 2 && card.name != "BLITZ" && card.name != "FLIT")
    actions--;

if (card.category == CARD_RELOAD)
{
    for (var i = 0; i < 7; i++)
    {
        if (verify(deck[cp][i]))
        {
            var originalCard = deck[cp][i].downgrade;
            
            if (verify(originalCard))
            {
                with (deck[cp][i])
                    instance_destroy();
                
                deck[cp][i] = originalCard;
                
                with (originalCard)
                    active = true;
            }
        }
    }
    
    if (turns < TURN_MAX || numPlayers == 2)
    {
        if (numPlayers == 1)
            turns++;
        
        futureState = STATE_ENEMY_HATCH;
        exit;
    }
    else if (turns == TURN_MAX)
    {
        futureState = STATE_GAME_OVER;
        exit;
    }
}
else
{
    if (numPlayers == 2 && actions == 0)
        futureState = STATE_PLAYER_HANDOFF;
    else
        futureState = STATE_CARD_SELECT;
    
    var _willHatch = false;
    
    with (o20_Enemy)
    {
        if (willHatch)
            _willHatch = true;
    }
    
    if (_willHatch)
        futureState = STATE_ENEMY_HATCH;
}
