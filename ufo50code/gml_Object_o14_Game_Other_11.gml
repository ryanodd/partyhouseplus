with (o14_Hand)
    visible = false;

set_view(1536, 0);
currRound++;
scr14_GetCurrQ(true);
scr14_GetOdds();

for (var i = 0; i < 3; i++)
{
    if (debt[i] > 0)
        debt[i] += ceil(debt[i] * (INTEREST_RATE / 100));
}

for (var i = 0; i < 3; i++)
{
    var mainOpp = -1;
    var mainOppCash = -99999999;
    
    for (var j = 0; j < 3; j++)
    {
        if (j != i && (scr14_GetCash(j) - debt[j]) >= mainOppCash)
        {
            mainOpp = j;
            mainOppCash = scr14_GetCash(j) - debt[j];
        }
    }
    
    cashGap[i] = scr14_GetCash(i) - debt[i] - mainOppCash;
}

if (currRound > 1)
{
    maxBet += maxBetIncrease;
    sponsorBonus += sponsorBonusIncrease;
}

if (currRound == roundsToWin)
    maxBet = 99999999;

if (global.cheatID == 3)
    maxBet = 99999999;

winner = -1;
thugActions = false;
currPlayer = -1;

if (global.cheatID == 1)
{
    eventType = scrChoose(1, 2, 3);
}
else if (currRound == 1)
{
    if (roundsToWin == 1)
        eventType = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3);
    else
        eventType = 0;
}
else if (currRound == roundsToWin)
{
    eventType = scrChoose(0, 0, 0, 1, 2, 3);
}
else
{
    eventType = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3);
}

newsEventToReport = eventType;
scr14_ChangeState(STATE_TURN_SETUP);
