with (o44__Food)
    instance_destroy();

with (o44__Fire)
    instance_destroy();

with (o44__Tower)
    instance_destroy();

with (o44__npcGranny)
    instance_destroy();

with (o44__Enemy)
    instance_destroy();

with (o44_Player)
    instance_destroy();

if (currLevel == 10 && substate == SUBSTATE_YOU_WIN)
{
    state = STATE_ENDING;
    substate = 0;
    goodEnd = true;
    
    for (i = 0; i < 11; i++)
    {
        if (level[i] != 2)
        {
            goodEnd = false;
            break;
        }
    }
    
    if (goodEnd)
        scrWin(global.CHERRY_WIN);
    else
        scrWin(global.GOLD_WIN);
    
    scrSaveGame(0);
}
else
{
    state = STATE_TRANSITION_BACK_TO_MAP;
}

with (oGame)
    fadeOut = true;
