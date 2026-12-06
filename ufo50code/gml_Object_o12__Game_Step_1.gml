if (instance_exists(o12__Debug))
    exit;

if (instance_exists(oTextBox))
{
    with (o12_Player)
        canCheck = false;
    
    skipFrame = true;
}
else if (skipFrame)
{
    if (bgmTrigSuppress)
    {
        bgmTrigSuppress = false;
        scr12_BGM();
    }
    
    with (o12_Player)
        canCheck = true;
    
    skipFrame = false;
    exit;
}
else if (state == GAMESTATE_MAP && allDead)
{
    with (party[0])
    {
        if (instance_exists(oGame) && !oGame.fadeOut && o12__Game.state < o12__Game.GAMESTATE_WARP)
        {
            with (oGame)
                fadeOut = true;
            
            o12__Game.state = o12__Game.GAMESTATE_WARP;
            o12__Game.warpX = x;
            o12__Game.warpY = y;
            deltaX = 0;
            deltaY = 0;
            exit;
        }
    }
}
else if (state == GAMESTATE_MAP)
{
    event_user(1);
}
