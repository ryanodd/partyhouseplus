SUB_INIT = 0;
SUB_EAT = 1;

if (substate == SUB_INIT)
{
    sfxTrig = false;
    need = NEED_NONE;
    
    if (carrySprite == sPet_Drink)
        sprite_index = sPet_BuddyDrink;
    else
        sprite_index = sPet_BuddyEat;
    
    image_index = 0;
    image_speed = 0.05;
    dir = DIR_DOWN;
    
    if (nodeHere == NODE_IN_LIVING && scrItemActive(ITEM_COUCH))
        tempY = 8;
    
    scrSwitchSub(SUB_EAT);
}
else if (substate == SUB_EAT)
{
    var _img = floor(image_index);
    
    if (_img == 0)
    {
        sfxTrig = false;
    }
    else if (!sfxTrig)
    {
        if (carrySprite == sPet_Drink)
            scrPetSfx(soundDrink);
        else
            scrPetSfx(soundEat);
    }
    
    if (stateCounter++ >= 180)
    {
        carrySprite = -1;
        fatigue += 100;
        hunger = max(0, hunger - hungerThresh);
        poop += 100;
        
        if (nodeHere == NODE_OUT_TREE && fatigue >= (fatigueThresh / 2))
        {
            scrSwitchState(STATE_SLEEP);
            exit;
        }
        
        scrSwitchState(STATE_THINK);
    }
}
