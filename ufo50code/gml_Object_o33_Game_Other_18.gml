if (subState == 0)
{
    scrBGM(bgm33_stingEnd, false);
    subState = 1;
    
    if (winner == 1)
        loser = 2;
    else if (winner == 2)
        loser = 1;
    else if (winner <= 0)
        loser = false;
    
    if (numPlayers == 2 && winner >= 1)
        player = winner;
    else
        player = 1;
}

if (subState == 1)
{
    stateTimer++;
    
    if (stateTimer > 240)
    {
        subState = 2;
        
        if (mode == MODE_SKIRMISH && metaMode == META_STORY)
        {
            scrTransition(15, 64, global.palette[25], -1, false);
        }
        else if (mode == MODE_WAR && campaignWinner != 0)
        {
            if (campaignWinner == 1)
                scrTransition(15, 64, global.palette[25], -1, false);
            else if (campaignWinner == 2)
                scrTransition(15, 64, global.palette[29], -1, false);
            else
                scrTransition(15, 64, global.palette[30], -1, false);
        }
        else
        {
            scrTransition(14, 32, 0, -1, false);
        }
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        if (global.attractMode)
        {
            scrExitToTitleScreen();
        }
        else if (mode == MODE_SKIRMISH)
        {
            if (numPlayers == 1 && metaMode == META_STORY)
            {
                campaignWinner = winner;
                futureState = STATE_WAR_OVER;
                room_goto(rm33_DiscLords);
                exit;
            }
            else
            {
                futureState = STATE_MODE_SELECT;
                room_goto(rm33_DiscLords);
                exit;
            }
        }
        else if (mode == MODE_WAR)
        {
            for (var p = 1; p <= 2; p++)
            {
                ds_list_clear(unitPool[p]);
                
                for (var i = 0; i < ds_list_size(battleList[p]); i++)
                {
                    var survivingUnit = ds_list_find_value(battleList[p], i);
                    
                    if (instance_exists(survivingUnit))
                        ds_list_add(unitPool[p], survivingUnit.type);
                }
                
                ds_list_clear(battleList[p]);
            }
            
            if (winner >= 1 && inCastle == loser)
                campaignWinner = winner;
            
            if (campaignWinner != 0)
            {
                futureState = STATE_WAR_OVER;
                room_goto(rm33_DiscLords);
                exit;
            }
            
            futureState = STATE_MAP_GEN;
            room_goto(rm33_DiscLords);
            exit;
        }
    }
}
