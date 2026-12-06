var _stageClear = true;

for (var i = 0; i < global.numPlayers; i++)
{
    with (player[i])
    {
        if (state != STATE_IN_HOLE)
            _stageClear = false;
    }
}

if (_stageClear)
{
    scr23_SetDM(DM_PRESS_BUTTON);
    scr23_SetState(STATE_RESULTS_PRE);
    exit;
}

var _nextPlayerNum = 0;

if (global.numPlayers == 2)
{
    var _player1 = player[0];
    var _player2 = player[1];
    var _STATE_IN_HOLE;
    
    with (_player1)
        _STATE_IN_HOLE = STATE_IN_HOLE;
    
    if (_player1.state == _STATE_IN_HOLE)
    {
        _nextPlayerNum = 1;
    }
    else if (_player2.state == _STATE_IN_HOLE)
    {
        _nextPlayerNum = 0;
    }
    else
    {
        with (_player1)
        {
            if (goalDist == _player2.goalDist && myTurn)
            {
                _nextPlayerNum = 1;
            }
            else if (goalDist < _player2.goalDist)
            {
                _nextPlayerNum = 1;
            }
            else
            {
            }
        }
    }
}

var _camX = 0;

with (o23_Ball)
{
    if (myTurn)
    {
        _camX = camX;
        lastDist = goalDist;
    }
}

with (o23_Ball)
{
    camX = _camX;
    myTurn = false;
    depth = -40;
}

with (o23__enemyB)
{
    if (destroyed[_nextPlayerNum])
        visible = false;
    else
        visible = true;
}

with (player[_nextPlayerNum])
{
    depth = -50;
    myTurn = true;
    event_user(EVENT_SHOT_SETUP);
    scr23_SetState(STATE_SHOT_AIM);
}
