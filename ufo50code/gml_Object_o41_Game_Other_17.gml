if (subState == 0)
{
    subState = 1;
    
    if (!suppressBgmChange)
        muteBGM();
    
    scrSfx(soundEnterDoor, 85);
    
    with (o41_Mini)
    {
        gravityOn = false;
        disableMovement = true;
        deltaX = 0;
        deltaY = 0;
    }
    
    scrTransition(TRANS_DOOR_IN_TYPE, TRANS_DOOR_IN_LENGTH, 0, -50, false);
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        scrTransition(-1, 8, 0, -50, false);
        subState = 2;
        exit;
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
    {
        futureState = STATE_PLAY;
        microInterior = !microInterior;
        microInteriorDepth = 0;
        
        if (verify(o41_Mini))
        {
            microDoorX = o41_Mini.x;
            microDoorY = o41_Mini.y;
        }
        
        if (microInterior)
        {
            microDoorSmallX = smallX;
            microDoorSmallY = smallY;
        }
        
        prevRoom = room;
        global.mmPrevLevel = global.mmLevel;
        var destRoom = scr41_ConnectMicroRooms(room);
        room_goto(destRoom);
        exit;
    }
}
