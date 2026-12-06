function scr39_GotoRoom(arg0, arg1)
{
    if (!verify(oGame))
        exit;
    
    if (!verify(o39__Game))
        exit;
    
    if (arg1 == GOTO_ROOM_STYLE_ZOOM)
        scrSfx(o39__Game.soundTransitionZoom, 30);
    else if (arg1 == GOTO_ROOM_STYLE_WALK)
        scrSfx(o39__Game.soundTransitionWalk, 30);
    
    o39__Game.nextRoom = arg0;
    
    if (!oGame.fadeOut)
    {
        oGame.fadeOut = true;
        o39__Game.state = STATE_FADEIN_TRANSITION;
    }
}
