SUB_INIT = 0;
SUB_BLEND = 1;
SUB_COOK = 2;

if (substate == SUB_INIT)
{
    if (nodeHere == NODE_IN_KITCHEN_RIGHT && carrySprite != -1)
    {
        if (carrySprite == sPet_ItemCarrot)
        {
            if (scrItemActive(ITEM_STOVE) && scrItemActive(ITEM_BLENDER))
                scrSwitchSub(scrChoose(SUB_COOK, SUB_BLEND));
            else if (scrItemActive(ITEM_STOVE))
                scrSwitchSub(SUB_COOK);
            else
                scrSwitchSub(SUB_BLEND);
        }
        else if (carrySprite == sPet_ItemFish)
        {
            scrSwitchSub(SUB_COOK);
        }
        else if (carrySprite == sPet_ItemFruit)
        {
            scrSwitchSub(SUB_BLEND);
        }
        else if (carrySprite == sPet_ItemGrapes)
        {
            scrSwitchSub(SUB_BLEND);
        }
        else
        {
            scrSwitchState(STATE_THINK);
            need = NEED_DONE;
        }
    }
    else
    {
        scrSwitchState(STATE_THINK);
        need = NEED_NONE;
    }
    
    food = carrySprite;
    carrySprite = -1;
}
else if (substate == SUB_BLEND)
{
    if (stateCounter == 0)
    {
        scrPetSfx(soundInteract[ITEM_BLENDER]);
        sprite_index = sPet_BuddyBlend;
        image_index = 0;
        image_speed = 0;
        
        with (item[ITEM_BLENDER])
        {
            sprite_index = sPet_ItemBlenderOn;
            image_speed = 0.3;
        }
    }
    
    if (stateCounter++ >= 160)
    {
        with (item[ITEM_BLENDER])
        {
            sprite_index = sPet_ItemBlender;
            image_speed = 0;
        }
        
        nodeDest = -1;
        carrySprite = sPet_Drink;
        need = NEED_EAT;
        scrSwitchState(STATE_THINK);
    }
}
else if (substate == SUB_COOK)
{
    if (stateCounter == 0)
    {
        scrPetSfx(soundInteract[ITEM_STOVE]);
        sprite_index = sPet_BuddyCook;
        image_index = 0;
        image_speed = 0;
        
        with (item[ITEM_STOVE])
        {
            sprite_index = sPet_ItemStoveOn;
            image_speed = 0.2;
        }
    }
    
    if (stateCounter++ >= 400)
    {
        with (item[ITEM_STOVE])
        {
            sprite_index = sPet_ItemStove;
            image_speed = 0;
        }
        
        nodeDest = -1;
        
        if (food == sPet_ItemCarrot)
            carrySprite = sPet_ItemCarrotCooked;
        else if (food == sPet_ItemFish)
            carrySprite = sPet_ItemFishCooked;
        
        need = NEED_EAT;
        scrSwitchState(STATE_THINK);
    }
}
