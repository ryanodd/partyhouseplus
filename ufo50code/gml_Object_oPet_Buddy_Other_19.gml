SUB_INIT = 0;
SUB_HOVER = 1;
SUB_FALL = 2;
SUB_BOUNCE = 3;
SUB_BOTTOM = 4;

if (substate == SUB_INIT)
{
    scrPetSfx(soundInteract[ITEM_TRAPDOOR]);
    
    if (scrItemActive(ITEM_BED))
        bottomY = 64;
    else
        bottomY = 80;
    
    shadowY = bottomY;
    
    with (item[ITEM_TRAPDOOR])
        sprite_index = sPet_ItemTrapDoorOn;
    
    scrSwitchSub(SUB_HOVER);
}
else if (substate == SUB_HOVER)
{
    if (stateCounter++ >= 16)
    {
        scrPetSfx(soundFall);
        scrSwitchSub(SUB_FALL);
        fallSpeed = 0;
    }
}
else if (substate == SUB_FALL)
{
    fallSpeed = min(zVelMax, fallSpeed + zGrav);
    y += fallSpeed;
    
    if (y > bottomY)
        y = bottomY;
    
    sprite_index = sPet_BuddyFall;
    
    if (y == bottomY)
    {
        with (item[ITEM_TRAPDOOR])
            sprite_index = sPet_ItemTrapDoor;
        
        if (scrItemActive(ITEM_BED))
        {
            scrPetSfx(soundBedBounce);
            scrSwitchSub(SUB_BOUNCE);
            y = bottomY;
            fallSpeed = -2;
        }
        else
        {
            scrSwitchSub(SUB_BOTTOM);
            y = bottomY;
            fallSpeed = 0;
        }
    }
}
else if (substate == SUB_BOUNCE)
{
    fallSpeed = min(zVelMax, fallSpeed + zGrav);
    y += fallSpeed;
    
    if (y > bottomY)
        y = bottomY;
    
    sprite_index = sPet_BuddyFall;
    
    if (y == bottomY && fallSpeed > 0)
    {
        y = bottomY;
        fallSpeed = 0;
        scrSwitchSub(SUB_BOTTOM);
    }
}
else if (substate == SUB_BOTTOM)
{
    if (stateCounter++ >= 80)
    {
        nodeHere = NODE_IN_BEDROOM + scrChoose(-1, 1);
        nodeDest = NODE_IN_BEDROOM;
        shadowY = -1;
        scrSwitchState(STATE_THINK);
    }
}
