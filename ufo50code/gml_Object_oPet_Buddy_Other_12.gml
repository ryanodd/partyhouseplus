SUB_INIT = 0;
SUB_FISH = 1;
SUB_FISH2 = 2;
SUB_FISH3 = 3;
SUB_GARDEN = 4;
SUB_FRIDGE = 5;
SUB_FRUIT = 6;
SUB_FINISH = 7;
SUB_FISH4 = 8;

if (substate == SUB_INIT)
{
    if (nodeHere == NODE_OUT_LAKE)
    {
        fishTime = rand(fishTimeMin, fishTimeMax);
        scrSwitchSub(SUB_FISH);
    }
    else if (nodeHere == NODE_OUT_RIGHT)
    {
        scrSwitchSub(SUB_GARDEN);
    }
    else if (nodeHere == NODE_IN_KITCHEN_LEFT)
    {
        scrSwitchSub(SUB_FRIDGE);
    }
    else if (nodeHere == NODE_OUT_MIDLEFT)
    {
        scrSwitchSub(SUB_FRUIT);
    }
    else
    {
        scrSwitchState(STATE_THINK);
        need = NEED_NONE;
    }
}
else if (substate == SUB_FISH)
{
    if (stateCounter == 0)
    {
        scrPetSfx(soundFishingStart);
        sprite_index = sPet_BuddyFish;
        image_index = 0;
        image_speed = 0;
    }
    
    if (stateCounter++ >= fishTime)
        scrSwitchSub(SUB_FISH2);
}
else if (substate == SUB_FISH2)
{
    if (stateCounter == 0)
    {
        scrPetSfx(soundFishingTug);
        sprite_index = sPet_BuddyFish;
        image_speed = 0.25;
    }
    
    if (stateCounter++ >= 120)
    {
        if (rand(1, 2) == 1)
            scrSwitchSub(SUB_FISH4);
        else
            scrSwitchSub(SUB_FISH3);
    }
}
else if (substate == SUB_FISH3)
{
    if (stateCounter == 0)
    {
        scrPetSfx(soundSuccess);
        sprite_index = sPet_BuddyFishCatch;
        image_index = 0;
        image_speed = 0;
    }
    
    if (stateCounter++ >= 120)
    {
        carrySprite = sPet_ItemFish;
        scrSwitchSub(SUB_FINISH);
    }
}
else if (substate == SUB_FISH4)
{
    if (stateCounter == 0)
    {
        scrPetSfx(soundFailure);
        
        if (rand(1, 2) == 1)
            sprite_index = sPet_BuddyFishFail1;
        else
            sprite_index = sPet_BuddyFishFail2;
        
        image_index = 0;
        image_speed = 0;
    }
    
    if (stateCounter++ >= 120)
    {
        fishTime = rand(fishTimeMin, fishTimeMax);
        scrSwitchSub(SUB_FISH);
    }
}
else if (substate == SUB_GARDEN)
{
    if (stateCounter == 0)
    {
        sprite_index = sPet_BuddyHarvest;
        image_index = 0;
        image_speed = 0.05;
    }
    
    if (stateCounter++ >= 240)
    {
        scrPetSfx(soundItemPickUp);
        
        with (oPet_ItemDirt)
            hasCarrot = false;
        
        carrySprite = sPet_ItemCarrot;
        scrSwitchSub(SUB_FINISH);
    }
}
else if (substate == SUB_FRIDGE)
{
    if (stateCounter == 0)
    {
        scrPetSfx(soundInteract[ITEM_FRIDGE]);
        sprite_index = sPet_BuddyFridge;
        image_index = 0;
        image_speed = 0.05;
        
        with (item[ITEM_FRIDGE])
            sprite_index = sPet_ItemFridgeOn;
    }
    
    if (stateCounter++ >= 240)
    {
        with (item[ITEM_FRIDGE])
            sprite_index = sPet_ItemFridge;
        
        carrySprite = sPet_ItemGrapes;
        scrSwitchSub(SUB_FINISH);
    }
}
else if (substate == SUB_FRUIT)
{
    scrPetSfx(soundItemPickUp);
    
    with (item[ITEM_FRUIT])
        state = 3;
    
    carrySprite = sPet_ItemFruit;
    scrSwitchSub(SUB_FINISH);
}
else if (substate == SUB_FINISH)
{
    nodeDest = -1;
    
    if ((scrItemActive(ITEM_STOVE) || scrItemActive(ITEM_BLENDER)) && carrySprite == sPet_ItemCarrot && rand(0, 1) == 1)
        need = NEED_PREP_FOOD;
    else if (scrItemActive(ITEM_STOVE) && carrySprite == sPet_ItemFish && rand(0, 1) == 1)
        need = NEED_PREP_FOOD;
    else if (scrItemActive(ITEM_BLENDER) && carrySprite == sPet_ItemFruit && rand(0, 1) == 1)
        need = NEED_PREP_FOOD;
    else if (scrItemActive(ITEM_BLENDER) && carrySprite == sPet_ItemGrapes && rand(0, 1) == 1)
        need = NEED_PREP_FOOD;
    else
        need = NEED_EAT;
    
    scrSwitchState(STATE_THINK);
}
