SUB_INIT = 0;
SUB_GET_BOOK = 1;

if (substate == SUB_INIT)
{
    if (itemCooldown[ITEM_BOOKS] > 0)
    {
        scrSwitchState(STATE_THINK);
        exit;
    }
    else
    {
        itemCooldown[ITEM_BOOKS] = COOLDOWN_TIME;
    }
    
    if (nodeHere == NODE_IN_BOOKSHELF)
    {
        scrSwitchSub(SUB_GET_BOOK);
    }
    else
    {
        scrSwitchState(STATE_THINK);
        need = NEED_NONE;
    }
}
else if (substate == SUB_GET_BOOK)
{
    if (stateCounter == 0)
    {
        scrPetSfx(soundInteract[ITEM_BOOKS]);
        sprite_index = sPet_BuddyFindBook;
        image_index = 0;
        image_speed = 0.05;
    }
    
    if (stateCounter++ >= 240)
    {
        need = NEED_READ_SPOT;
        carrySprite = sPet_Book;
        nodeDest = -1;
        scrSwitchState(STATE_THINK);
    }
}
