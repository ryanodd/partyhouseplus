if (state == STATE_NORMAL)
{
    if (newItemBlinkTimer > 0)
    {
        newItemBlinkTimer -= 1;
    }
    else
    {
        newItemBlinkToggle = false;
        alarm[0] = -1;
    }
}

if (loadGame)
{
    scrLoadGame();
    loadGame = false;
    
    if (!scr39_InvHas("THE SPOON"))
    {
        currRoom = ROOM_WARNING;
        state = STATE_WARNING;
        substate = 0;
        miscCount = 60;
        set_view(1152, 1344);
    }
}
