SUB_INIT = 0;
SUB_OPEN_VIEW = 1;
SUB_WAIT = 2;
SUB_UFO_FLYBY = 3;
SUB_WAIT_AGAIN = 4;
SUB_CLOSE_VIEW = 5;

if (substate == SUB_INIT)
{
    if (itemCooldown[ITEM_TELESCOPE] > 0)
    {
        scrSwitchState(STATE_THINK);
        exit;
    }
    else
    {
        itemCooldown[ITEM_TELESCOPE] = COOLDOWN_TIME;
    }
    
    scrPetSfx(soundInteract[actionItem]);
    sprite_index = sPet_BuddyTelescope;
    image_index = 0;
    image_speed = 0;
    
    with (item[ITEM_TELESCOPE])
    {
        if (global.libraryBG == 7 || global.libraryBG == 8)
        {
            sprite_index = sPet_ItemTelescopeOn2;
            mainSprite = sPet_ItemTelescope2;
        }
        else
        {
            sprite_index = sPet_ItemTelescopeOn;
            mainSprite = sPet_ItemTelescope;
        }
        
        image_index = 0;
        image_speed = 0.1;
    }
    
    scrSwitchSub(SUB_OPEN_VIEW);
}
else if (substate == SUB_OPEN_VIEW)
{
    var _animationOver = false;
    
    with (item[ITEM_TELESCOPE])
    {
        if (scrAnimationOver())
        {
            _animationOver = true;
            image_index = image_number - 1;
            image_speed = 0;
        }
    }
    
    if (_animationOver)
    {
        activityTime = scrIRandomRange(200, 420);
        scrSwitchSub(SUB_WAIT);
    }
}
else if (substate == SUB_WAIT)
{
    if (stateCounter++ >= activityTime)
    {
        with (item[ITEM_TELESCOPE])
        {
            if (global.libraryBG == 7 || global.libraryBG == 8)
            {
                sprite_index = sPet_ItemTelescopeUFO2;
                mainSprite = sPet_ItemTelescope2;
            }
            else
            {
                sprite_index = sPet_ItemTelescopeUFO;
                mainSprite = sPet_ItemTelescope;
            }
            
            image_speed = 0.2;
            image_index = 0;
        }
        
        scrSwitchSub(SUB_UFO_FLYBY);
    }
}
else if (substate == SUB_UFO_FLYBY)
{
    var _animationOver = false;
    
    with (item[ITEM_TELESCOPE])
    {
        if (scrAnimationOver())
        {
            _animationOver = true;
            image_index = image_number - 1;
            image_speed = 0;
        }
    }
    
    if (_animationOver)
    {
        activityTime = scrIRandomRange(100, 200);
        scrSwitchSub(SUB_WAIT_AGAIN);
    }
}
else if (substate == SUB_WAIT_AGAIN)
{
    if (stateCounter++ >= activityTime)
    {
        with (item[ITEM_TELESCOPE])
        {
            if (global.libraryBG == 7 || global.libraryBG == 8)
            {
                sprite_index = sPet_ItemTelescopeOn2;
                mainSprite = sPet_ItemTelescope2;
            }
            else
            {
                sprite_index = sPet_ItemTelescopeOn;
                mainSprite = sPet_ItemTelescope;
            }
            
            image_speed = -0.1;
            image_index = image_number - 1;
        }
        
        scrSwitchSub(SUB_CLOSE_VIEW);
    }
}
else if (substate == SUB_CLOSE_VIEW)
{
    var _animationOver = false;
    
    with (item[ITEM_TELESCOPE])
    {
        if ((image_index - image_speed) < 1)
        {
            _animationOver = true;
            image_index = 0;
            image_speed = 0;
            
            if (global.libraryBG == 7 || global.libraryBG == 8)
            {
                sprite_index = sPet_ItemTelescope2;
                mainSprite = sPet_ItemTelescope2;
            }
            else
            {
                sprite_index = sPet_ItemTelescope;
                mainSprite = sPet_ItemTelescope;
            }
        }
    }
    
    if (_animationOver)
        scrSwitchState(STATE_THINK);
}
