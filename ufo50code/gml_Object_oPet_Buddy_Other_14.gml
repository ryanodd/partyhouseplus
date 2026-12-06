SUB_INIT = 0;
SUB_POOP = 1;

if (substate == SUB_INIT)
{
    need = NEED_NONE;
    sprite_index = sPet_BuddyPoop;
    image_speed = 0.05;
    
    if (scrItemActive(ITEM_TOILET) && nodeHere == NODE_IN_TOILET)
        tempY = 14;
    
    scrSwitchSub(SUB_POOP);
}

if (state == STATE_POOP)
{
    if (stateCounter == 0)
        scrPetSfx(soundPooping);
    
    if (stateCounter++ >= 240)
    {
        scrPetSfx(soundPooped);
        var _poopObj;
        
        if (scrItemActive(ITEM_TOILET) && nodeHere == NODE_IN_TOILET)
            _poopObj = instance_create_depth(x, y - 12, 0, oPet_TempObject);
        else
            _poopObj = instance_create_depth(x, y, 0, oPet_TempObject);
        
        with (_poopObj)
        {
            sprite_index = sPet_ItemPoop;
            image_speed = 0.1;
            inside = true;
            life = 1800;
            
            if (scrItemActive(other.ITEM_TOILET) && other.nodeHere == other.NODE_IN_TOILET)
                life = 200;
            
            canBounce = true;
            hasShadow = false;
        }
        
        poop = 0;
        scrSwitchState(STATE_THINK);
    }
}
