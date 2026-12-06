if (subState == 0)
{
    stateTimer++;
    scr41_Freeze();
    nuclearBlast = 0;
    whiteScreen = false;
    screenShake = false;
    
    if (stateTimer >= 121)
    {
        scrSfx(soundSizeChange, 85);
        scrTransition(TRANS_GROW_IN_TYPE, TRANS_GROW_IN_LENGTH, 0, -50, false);
        subState = 1;
    }
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        blackScreen = false;
        screenShake = false;
        justDied = true;
        
        if (scr41_GetLevel() == LEVEL_MICRO && !interior)
        {
            if (!microInterior)
            {
                diedAtomX = atomX;
                diedAtomY = atomY;
                diedSmallX = smallX;
                diedSmallY = smallY;
            }
            else
            {
                diedAtomX = atomX;
                diedAtomY = atomY;
                diedSmallX = microDoorSmallX;
                diedSmallY = microDoorSmallY;
            }
        }
        else
        {
            diedAtomX = -1;
            diedAtomY = -1;
            diedSmallX = -1;
            diedSmallY = -1;
        }
        
        with (global.mmBoss)
            instance_destroy();
        
        global.mmBoss = instance_create(0, 0, o41_StructBoss);
        prevRoom = room;
        global.mmPrevLevel = global.mmLevel;
        room_goto(rm41_Regular);
        futureState = STATE_PLAY;
    }
}
