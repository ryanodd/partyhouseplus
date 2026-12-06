function scr13_SpottedPlayer(arg0, arg1)
{
    if (controller != 0)
        exit;
    
    if (hp < 0)
        exit;
    
    if (!verify(o13_Game))
        exit;
    
    if (arg0 && !sawPlayer)
    {
        alertSoundTrig = true;
        
        if (mode != CHASE && o13_Game.state == o13_Game.STATE_TURN_GO)
        {
        }
    }
    
    sawPlayer = SIGHT_MEMORY;
    mode = CHASE;
    chaseX = true;
    chaseY = true;
    ladderOffTime = 120;
    sawPlayerID = arg1;
    ladderClimber = true;
    
    if (onLadder && verify(sawPlayerID))
    {
        if (ladderYDir == -1 && sawPlayerID.y > y)
            ladderYDir = 1;
        else if (ladderYDir == 1 && sawPlayerID.y < y)
            ladderYDir = -1;
    }
}
