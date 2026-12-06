SUB_INIT = 0;
SUB_READ = 1;

if (substate == SUB_INIT)
{
    scrPetSfx(soundBookOpen);
    need = NEED_NONE;
    sprite_index = sPet_BuddyRead;
    image_index = 0;
    image_speed = 0.05;
    carrySprite = sPet_BookOpen;
    
    if (nodeHere == NODE_IN_LIVING && scrItemActive(ITEM_COUCH))
        tempY = 12;
    
    if (nodeHere == NODE_IN_TOILET && scrItemActive(ITEM_TOILET))
        tempY = 14;
    
    activityTime = rand(READ_TIME_MIN, READ_TIME_MAX);
    scrSwitchSub(SUB_READ);
}

if (substate == SUB_READ)
{
    if (stateCounter++ >= activityTime)
    {
        if (nodeHere == NODE_IN_TOILET)
        {
            scrPetSfx(soundPooped);
            var _poopObj = instance_create_depth(x, y - 12, 0, oPet_TempObject);
            
            with (_poopObj)
            {
                sprite_index = sPet_ItemPoop;
                image_speed = 0.1;
                inside = true;
                life = 1800;
                
                if (scrItemActive(other.ITEM_TOILET))
                    life = 200;
                
                canBounce = true;
                hasShadow = false;
            }
            
            poop = 0;
        }
        
        carrySprite = sPet_Book;
        need = NEED_RETURN_BOOK;
        nodeDest = NODE_IN_BOOKSHELF;
        scrSwitchState(STATE_THINK);
    }
}
