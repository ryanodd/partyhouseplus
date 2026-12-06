SUB_INIT = 0;
SUB_SCORES = 1;

if (substate == SUB_INIT)
{
    if (!instance_exists(oHighscore))
        scrHighscore(global.currGameID, -1, -1);
    
    scrSwitchSub(SUB_SCORES);
}
else if (substate == 1)
{
    if (!instance_exists(oHighscore))
    {
        if (statePrev == STATE_TITLE)
        {
            scrSwitchState(STATE_TITLE);
            scrSwitchSub(SUB_TITLE);
        }
        else
        {
            scrSwitchState(STATE_TITLE);
        }
    }
}
