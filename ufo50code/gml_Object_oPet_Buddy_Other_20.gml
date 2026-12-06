SUB_INIT = 0;
SUB_RAISE_CLUB = 1;
SUB_PAUSE = 2;
SUB_HIT = 3;
SUB_WATCH = 4;

if (substate == SUB_INIT)
{
    if (itemCooldown[ITEM_GOLF_BALL] > 0)
    {
        scrSwitchState(STATE_THINK);
        exit;
    }
    else
    {
        itemCooldown[ITEM_GOLF_BALL] = COOLDOWN_TIME;
    }
    
    sprite_index = sPet_BuddyGolfStart;
    image_index = 0;
    image_speed = 0.1;
    scrSwitchSub(SUB_RAISE_CLUB);
}
else if (substate == SUB_RAISE_CLUB)
{
    if (scrAnimationOver())
    {
        image_index = image_number - 1;
        image_speed = 0;
        scrSwitchSub(SUB_PAUSE);
    }
}
else if (substate == SUB_PAUSE)
{
    if (stateCounter++ >= 80)
    {
        sfxTrig = false;
        sprite_index = sPet_BuddyGolfFinish;
        image_index = 0;
        image_speed = 0.3;
        scrSwitchSub(SUB_HIT);
    }
}
else if (substate == SUB_HIT)
{
    if (image_index >= 4 && scrItemActive(ITEM_GOLF_BALL))
    {
        if (!sfxTrig)
            scrPetSfx(soundInteract[ITEM_GOLF_BALL]);
        
        with (item[ITEM_GOLF_BALL])
        {
            hspeed = -3;
            vspeed = -3;
        }
    }
    
    if (scrAnimationOver())
    {
        image_index = image_number - 1;
        image_speed = 0;
        scrSwitchSub(SUB_WATCH);
    }
}
else if (substate == SUB_WATCH)
{
    if (stateCounter++ >= 300)
    {
        with (item[ITEM_GOLF_BALL])
        {
            speed = 0;
            x = 32;
            y = 168;
            active = false;
        }
        
        scrSwitchState(STATE_THINK);
    }
}
