if (currTeam == 1)
    oppTeam = 2;
else
    oppTeam = 1;

if ((timer % 24) == 0)
{
    for (var i = 0; i < NUM_UNITS; i++)
    {
        myUnits[i] = 0;
        oppUnits[i] = 0;
        
        with (UNIT_OBJECTS[i])
        {
            if (team == other.currTeam)
                other.myUnits[i]++;
            else if (team == other.oppTeam)
                other.oppUnits[i]++;
        }
    }
    
    scr50_PredictBattle(myUnits, oppUnits, currTerrain, surpriseAttack, currTeam);
    var highStakes = false;
    var oppCastles = 0;
    
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
        {
            if (map[i][j].owner == oppTeam && map[i][j].terrain <= 2)
                oppCastles++;
        }
    }
    
    if (oppCastles >= CASTLES_TO_WIN && flagCounter[oppTeam] >= 2)
        highStakes = true;
    
    var closestEnemyX = -100;
    var mostForwardX = 4000;
    
    with (o50__Unit)
    {
        if (team == other.oppTeam && x > closestEnemyX)
            closestEnemyX = x;
        
        if (team == other.currTeam && x < mostForwardX)
            mostForwardX = x;
    }
    
    var _orderDecision = ORDER_NONE;
    
    if ((oppCombatValue - myCombatValue) >= 40 && !highStakes && defendPlayer == currTeam && instance_number(o50_Building) > 0 && AI_RAZE_AND_FLEE)
    {
        _orderDecision = ORDER_RAZE;
    }
    else if ((oppCombatValue - myCombatValue) >= 40 && !highStakes && (attackPlayer == currTeam || retreatAvail) && AI_RAZE_AND_FLEE)
    {
        _orderDecision = ORDER_FLEE;
    }
    else if (myTotalRangeValue == 0)
    {
        _orderDecision = ORDER_ATTACK;
    }
    else if (myUnits[BOMBERS] > 0 && oppTotalRangeValue == 0 && oppUnits[BOMBERS] == 0)
    {
        _orderDecision = ORDER_ATTACK;
    }
    else if (myTotalUnitValue == myTotalRangeValue)
    {
        if (oppTotalRangeValue == 0 && defendPlayer == currTeam)
            _orderDecision = ORDER_HOLD;
        else if (currTerrain == currTeam)
            _orderDecision = ORDER_HOLD;
        else
            _orderDecision = ORDER_ATTACK;
    }
    else if (currTerrain == currTeam && closestEnemyX < (camera_get_view_x(view_get_camera(0)) + 240) && myTotalRangeValue > oppTotalRangeValue && mostForwardX > (camera_get_view_x(view_get_camera(0)) + 200))
    {
        _orderDecision = ORDER_HOLD;
    }
    else if (defendPlayer == currTeam && (stalemateTimer > 96 || combatTimer <= 96))
    {
        _orderDecision = ORDER_HOLD;
    }
    else
    {
        _orderDecision = ORDER_ATTACK;
    }
    
    if (_orderDecision != ORDER_NONE)
    {
        with (o50__Unit)
        {
            if (team == other.currTeam && orders != _orderDecision && orders != ORDER_NONE)
            {
                orders = _orderDecision;
                goal = -4;
            }
        }
    }
}
