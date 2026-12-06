function scr13_BecomeAlert(arg0, arg1, arg2)
{
    if (controller != 0)
        exit;
    
    if (hp <= 0)
        exit;
    
    if (sawPlayer)
        exit;
    
    if (!verify(o13_Game))
        exit;
    
    image_index = FRAME_RUN;
    
    if (arg0 && mode != CHASE)
    {
        alertSoundTrig = true;
        
        if (o13_Game.state == o13_Game.STATE_TURN_GO)
        {
        }
    }
    
    mode = CHASE;
    chaseX = true;
    chaseY = true;
    chaseTargetX = arg1;
    chaseTargetY = arg2;
    chaseTime = 0;
    ladderOffTime = 120;
    ladderClimber = true;
    
    if (onLadder)
    {
        if (arg2 < y)
            ladderYDir = -1;
        else
            ladderYDir = 1;
    }
}
