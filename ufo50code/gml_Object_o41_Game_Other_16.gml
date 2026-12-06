if (subState == 0)
{
    subState = 1;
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
        if (room == rm41_Small)
        {
            var door = -4;
            
            with (o41_Mini)
                door = instance_place(x, y, o41_EntranceManual);
            
            if (verify(door))
            {
                futureState = STATE_DOOR_SMALL;
                interior = scr41_IntGetDestination();
                intEntranceX = door.x;
                intEntranceY = door.y;
                intAtomX = atomX;
                intAtomY = atomY;
                futureState = STATE_PLAY;
                prevRoom = room;
                global.mmPrevLevel = global.mmLevel;
                
                if (!interior)
                    room_goto(rm41_Small);
                else
                    room_goto(interior);
                
                exit;
            }
            else
            {
                futureState = STATE_PLAY;
                disableMovement = false;
                gravityOn = true;
                exit;
            }
        }
        else if (interior)
        {
            var door = -4;
            
            with (o41_Mini)
                door = instance_place(x, y, o41_ExitManual);
            
            if (verify(door))
            {
                futureState = STATE_DOOR_SMALL;
                intExitX = door.x;
                intExitY = door.y;
                prevInterior = interior;
                interior = false;
                futureState = STATE_PLAY;
                prevRoom = room;
                global.mmPrevLevel = global.mmLevel;
                
                if (!interior)
                    room_goto(rm41_Small);
                else
                    room_goto(interior);
                
                exit;
            }
            else
            {
                futureState = STATE_PLAY;
                disableMovement = false;
                gravityOn = true;
                exit;
            }
        }
    }
}
