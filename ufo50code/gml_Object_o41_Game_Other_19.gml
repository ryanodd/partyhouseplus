if (subState == 0)
{
    subState = 1;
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
        for (var i = 0; i < UP_NUM_UPGRADES; i++)
            global.mmUpgrades[i] = false;
        
        scr41_ObjectClear(global.mmObj);
        scr41_ObjectClear(global.mmStoreObj[0]);
        scr41_ObjectClear(global.mmStoreObj[1]);
        prevRoom = room;
        global.mmPrevLevel = global.mmLevel;
        room_goto(rm41_RegularEnding);
        exit;
    }
}
