SUB_INIT = 0;
SUB_ACT = 1;
SUB_HAT_SPIN = 2;

if (substate == SUB_INIT)
{
    if (global.all50 > 0)
    {
        sprite_index = sPet_BuddyCelebrate;
        image_index = 0;
        image_speed = 0.05;
        activityTime = 1100;
        scrSwitchSub(SUB_ACT);
        exit;
    }
    
    if (actionItem < 1)
    {
        scrSwitchState(STATE_THINK);
        exit;
    }
    
    if (itemCooldown[actionItem] > 0)
    {
        scrSwitchState(STATE_THINK);
        exit;
    }
    else
    {
        itemCooldown[actionItem] = COOLDOWN_TIME;
    }
    
    if (actionItem == ITEM_DESK || actionItem == ITEM_PHONE)
        itemCooldown[actionItem] = 0;
    
    activityTime = rand(GENERIC_TIME_MIN, GENERIC_TIME_MAX);
    
    if (actionItem == ITEM_MIRROR || actionItem == ITEM_HAT_RACK)
        activityTime /= 2;
    
    if (instance_exists(item[actionItem]))
    {
        scrPetSfx(soundInteract[actionItem]);
        sprite_index = item[actionItem].buddySprite;
        image_index = 0;
        image_speed = 0.05;
        
        if (actionItem == ITEM_JUMP_ROPE)
            image_speed = 0.1;
        
        if (actionItem != ITEM_CANVAS)
            item[actionItem].image_index = 0;
        
        item[actionItem].sprite_index = item[actionItem].altSprite;
        
        if (actionItem == ITEM_JUMP_ROPE)
            item[actionItem].hasShadow = false;
    }
    
    if (actionItem == ITEM_JUMP_ROPE || actionItem == ITEM_BIKE)
        fatigue += 100;
    
    scrSwitchSub(SUB_ACT);
}
else if (substate == SUB_ACT)
{
    if (actionItem == ITEM_TUB)
        tempY = 15;
    else if (actionItem == ITEM_HOT_TUB)
        tempY = 15;
    else if (actionItem == ITEM_BIKE)
        tempY = 13;
    else if (actionItem == ITEM_DESK)
        tempY = 4;
    
    if (actionItem == ITEM_JUMP_ROPE)
    {
        var _img = floor(image_index);
        
        if (_img == 0)
            sfxTrig = false;
        else if (_img == 2 && !sfxTrig)
            scrPetSfx(soundJump);
    }
    
    if (activityTime != -1 && stateCounter++ >= activityTime)
    {
        if (global.all50 > 0)
        {
            scrSwitchState(STATE_THINK);
            exit;
        }
        
        if (actionItem == ITEM_HAT_RACK)
        {
            scrSwitchSub(SUB_HAT_SPIN);
            sprite_index = sPet_BuddyHatSpin;
            image_index = 0;
            exit;
        }
        
        if (instance_exists(item[actionItem]))
        {
            item[actionItem].sprite_index = item[actionItem].mainSprite;
            
            if (actionItem == ITEM_JUMP_ROPE)
                item[actionItem].hasShadow = true;
            
            if (actionItem == ITEM_CANVAS && item[actionItem].image_index < 3)
                item[actionItem].image_index++;
        }
        
        actionPrev = actionItem;
        actionItem = -1;
        scrSwitchState(STATE_THINK);
    }
}
else if (substate == SUB_HAT_SPIN)
{
    if (scrAnimationOver())
    {
        if (instance_exists(item[actionItem]))
            item[actionItem].sprite_index = item[actionItem].mainSprite;
        
        actionPrev = actionItem;
        actionItem = -1;
        scrSwitchState(STATE_THINK);
    }
}
