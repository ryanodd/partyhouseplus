SUB_INIT = 0;
SUB_PAUSE = 1;
SUB_CHECK_NEEDS = 2;
SUB_SHOW_NEED = 3;
SUB_INTERACT = 4;
SUB_SET_DEST = 5;
SUB_WHERE_NEXT = 6;
SUB_CHILL = 7;

if (substate == SUB_INIT)
{
    speed = 0;
    sprite_index = sPet_Buddy;
    image_index = dir * 4;
    image_speed = 0;
    tempY = 0;
    scrSwitchSub(SUB_PAUSE);
}
else if (substate == SUB_PAUSE)
{
    if (stateCounter++ >= IDLE_TIME)
    {
        if (global.all50 > 0)
        {
            fatigue = 0;
            hunger = 0;
            poop = 0;
            need = NEED_EXPRESS_JOY;
            scrSwitchSub(SUB_SHOW_NEED);
        }
        else
        {
            scrSwitchSub(SUB_CHECK_NEEDS);
        }
    }
}
else if (substate == SUB_CHECK_NEEDS)
{
    if (need != NEED_NONE)
    {
        scrSwitchSub(SUB_SET_DEST);
    }
    else if (poop >= poopThresh)
    {
        nodeDest = -1;
        need = NEED_POOP;
        scrSwitchSub(SUB_SHOW_NEED);
    }
    else if (hunger >= hungerThresh)
    {
        nodeDest = -1;
        need = NEED_FOOD;
        scrSwitchSub(SUB_SHOW_NEED);
    }
    else if (fatigue >= fatigueThresh)
    {
        nodeDest = -1;
        need = NEED_SLEEP;
        scrSwitchSub(SUB_SHOW_NEED);
    }
    else if (statePrev == STATE_GENERIC_ACTION && (actionPrev == ITEM_JUMP_ROPE || actionPrev == ITEM_BIKE || actionPrev == ITEM_HAT_RACK))
    {
        need = NEED_STRETCH;
        scrSwitchSub(SUB_SHOW_NEED);
    }
    else if (statePrev == STATE_GENERIC_ACTION && (actionPrev == ITEM_HOT_TUB || actionPrev == ITEM_CANVAS || actionPrev == ITEM_TELESCOPE || actionPrev == ITEM_TV || actionPrev == ITEM_LX || actionPrev == ITEM_GUITAR || actionPrev == ITEM_GOLF_BALL))
    {
        need = NEED_EXPRESS_JOY;
        scrSwitchSub(SUB_SHOW_NEED);
    }
    else if (!chilled && rand(1, CHILL_CHANCE) == 1)
    {
        switch (rand(1, 2))
        {
            case 2:
                sprite_index = sPet_BuddyChill2;
                break;
            
            default:
                sprite_index = sPet_BuddyChill1;
                break;
        }
        
        image_index = 0;
        image_speed = 0.1;
        chillTime = rand(CHILL_TIME_MIN, CHILL_TIME_MAX);
        scrSwitchSub(SUB_CHILL);
    }
    else
    {
        chilled = false;
        scrSwitchSub(SUB_INTERACT);
    }
}
else if (substate == SUB_CHILL)
{
    if (stateCounter++ >= chillTime && image_index <= 2)
    {
        chilled = true;
        chillTime = 0;
        scrSwitchSub(SUB_CHECK_NEEDS);
    }
}
else if (substate == SUB_SHOW_NEED)
{
    chilled = false;
    
    if (stateCounter == 0)
    {
        scrPetSfx(soundEmote[need]);
        
        if (need == NEED_POOP)
            sprite_index = sPet_BuddyNeedToPoop;
        else if (need == NEED_FOOD)
            sprite_index = sPet_BuddyNeedFood;
        else if (need == NEED_SLEEP)
            sprite_index = sPet_BuddyNeedSleep;
        else if (need == NEED_STRETCH)
            sprite_index = sPet_BuddyNeedStretch;
        else if (need == NEED_EXPRESS_JOY)
            sprite_index = sPet_BuddyNeedExpressJoy;
        
        image_index = 0;
        image_speed = 0.05;
    }
    
    if (stateCounter++ >= SHOW_NEED_TIME)
    {
        global.all50 = 0;
        
        if (need == NEED_STRETCH || need == NEED_EXPRESS_JOY)
        {
            actionPrev = -1;
            need = NEED_NONE;
            scrSwitchSub(SUB_INTERACT);
        }
        else
        {
            scrSwitchSub(SUB_SET_DEST);
        }
    }
}
else if (substate == SUB_INTERACT)
{
    if (interacted)
    {
        scrSwitchSub(SUB_SET_DEST);
        exit;
    }
    
    interacted = true;
    var _doAction;
    
    if (rand(1, ACTION_CHANCE) == 1)
        _doAction = true;
    else
        _doAction = false;
    
    if (nodeHere == 0 || nodeHere == (OFF_PATH_START - 1))
        _doAction = true;
    
    if (_doAction)
    {
        if (nodeHere == NODE_IN_LIVING && scrItemActive(ITEM_COUCH) && fatigue > (fatigueThresh / 4))
        {
            scrSwitchState(STATE_SLEEP);
            exit;
        }
        
        if (nodeHere == NODE_OUT_TREE && scrItemActive(ITEM_PICNIC_BLANKET) && fatigue > (fatigueThresh / 4))
        {
            scrSwitchState(STATE_SLEEP);
            exit;
        }
        
        if (nodeHere == NODE_OUT_MID && scrItemActive(ITEM_WATER_CAN))
        {
            scrSwitchState(STATE_WATER_BUSHES);
            exit;
        }
        
        if (nodeHere == NODE_IN_STAIRS_2T && scrItemActive(ITEM_PHONE))
        {
            actionItem = ITEM_PHONE;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_IN_OFFICE && scrItemActive(ITEM_DESK))
        {
            actionItem = ITEM_DESK;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_IN_PLAYROOM && scrItemActive(ITEM_LX))
        {
            actionItem = ITEM_LX;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_IN_TV && scrItemActive(ITEM_TV))
        {
            actionItem = ITEM_TV;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_IN_STAIRS_2B && scrItemActive(ITEM_GUITAR))
        {
            actionItem = ITEM_GUITAR;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_IN_BATHROOM && scrItemActive(ITEM_TUB))
        {
            actionItem = ITEM_TUB;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_OUT_HOT_TUB && scrItemActive(ITEM_HOT_TUB))
        {
            actionItem = ITEM_HOT_TUB;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_IN_ATTIC_LEFT && scrItemActive(ITEM_BIKE))
        {
            actionItem = ITEM_BIKE;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_OUT_FAR_LEFT && scrItemActive(ITEM_GOLF_BALL))
        {
            scrSwitchState(STATE_GOLF);
            exit;
        }
        
        if (nodeHere == NODE_IN_STAIRS_3T)
        {
            if (scrItemActive(ITEM_MIRROR) && scrItemActive(ITEM_TELESCOPE))
            {
                actionItem = scrChoose(ITEM_MIRROR, ITEM_TELESCOPE);
                
                if (actionItem == ITEM_MIRROR)
                    scrSwitchState(STATE_GENERIC_ACTION);
                else
                    scrSwitchState(STATE_TELESCOPE);
                
                exit;
            }
            
            if (scrItemActive(ITEM_MIRROR))
            {
                actionItem = ITEM_MIRROR;
                scrSwitchState(STATE_GENERIC_ACTION);
                exit;
            }
            
            if (scrItemActive(ITEM_TELESCOPE))
            {
                actionItem = ITEM_TELESCOPE;
                scrSwitchState(STATE_TELESCOPE);
                exit;
            }
        }
        
        if (nodeHere == NODE_IN_ENTRYWAY && scrItemActive(ITEM_HAT_RACK))
        {
            actionItem = ITEM_HAT_RACK;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_IN_ATTIC_RIGHT && scrItemActive(ITEM_TRAPDOOR))
        {
            scrSwitchState(STATE_TRAPDOOR);
            exit;
        }
        
        if (nodeHere == NODE_OUT_LEFT && scrItemActive(ITEM_CANVAS))
        {
            actionItem = ITEM_CANVAS;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_OUT_JUMP_ROPE && scrItemActive(ITEM_JUMP_ROPE))
        {
            actionItem = ITEM_JUMP_ROPE;
            scrSwitchState(STATE_GENERIC_ACTION);
            exit;
        }
        
        if (nodeHere == NODE_IN_BOOKSHELF && scrItemActive(ITEM_BOOKS))
        {
            scrSwitchState(STATE_BOOKSHELF);
            exit;
        }
    }
    
    scrSwitchSub(SUB_SET_DEST);
}
else if (substate == SUB_SET_DEST)
{
    if (nodeDest != -1)
    {
        scrSwitchSub(SUB_WHERE_NEXT);
    }
    else if (need == NEED_POOP)
    {
        if (scrItemActive(ITEM_TOILET))
            nodeDest = NODE_IN_TOILET;
        else
            nodeDest = NODE_OUT_SIDE_HOUSE;
    }
    else if (need == NEED_FOOD)
    {
        nodeDest = NODE_OUT_LAKE;
        
        if (instance_exists(oPet_ItemFruit) && oPet_ItemFruit.state == 2 && rand(1, 3) == 1)
            nodeDest = NODE_OUT_MIDLEFT;
        else if (instance_exists(oPet_ItemDirt) && oPet_ItemDirt.hasCarrot && rand(1, 2) == 1)
            nodeDest = NODE_OUT_RIGHT;
        else if (scrItemActive(ITEM_FRIDGE) && rand(1, 2) == 1)
            nodeDest = NODE_IN_KITCHEN_LEFT;
    }
    else if (need == NEED_SLEEP)
    {
        if (nodeHere == NODE_OUT_TREE)
        {
            nodeDest = NODE_OUT_TREE;
        }
        else if (rand(1, 3) == 1)
        {
            if (scrItemActive(ITEM_COUCH) && scrItemActive(ITEM_PICNIC_BLANKET))
                nodeDest = scrChoose(NODE_IN_LIVING, NODE_OUT_TREE);
            else if (scrItemActive(ITEM_COUCH))
                nodeDest = NODE_IN_LIVING;
            else if (scrItemActive(ITEM_PICNIC_BLANKET))
                nodeDest = NODE_OUT_TREE;
            else
                nodeDest = NODE_IN_BEDROOM;
        }
        else
        {
            nodeDest = NODE_IN_BEDROOM;
        }
    }
    else if (need == NEED_PREP_FOOD)
    {
        nodeDest = NODE_IN_KITCHEN_RIGHT;
    }
    else if (need == NEED_EAT)
    {
        if (rand(1, 2) == 1 && tree > 0)
            nodeDest = NODE_OUT_TREE;
        else
            nodeDest = NODE_IN_LIVING;
    }
    else if (need == NEED_READ_SPOT)
    {
        if (rand(1, 2) == 1 && tree > 0)
            nodeDest = NODE_OUT_TREE;
        else if (rand(1, 3) <= 2 && scrItemActive(ITEM_TOILET) && poop > 0)
            nodeDest = NODE_IN_TOILET;
        else
            nodeDest = NODE_IN_LIVING;
    }
    else
    {
        if (nodeHere < (OFF_PATH_START * (1/3)))
            nodeDest = scrChoose(OFF_PATH_START - 1, OFF_PATH_START - 2);
        else if (nodeHere > (OFF_PATH_START * (2/3)))
            nodeDest = scrChoose(0, 1);
        else
            nodeDest = scrChoose(0, 1, OFF_PATH_START - 1, OFF_PATH_START - 2);
        
        scrSwitchSub(SUB_WHERE_NEXT);
    }
}
else if (substate == SUB_WHERE_NEXT)
{
    if (nodeDest == -1)
    {
        scrSwitchSub(SUB_SET_DEST);
    }
    else if (nodeHere != nodeDest && nodeHere >= OFF_PATH_START)
    {
        nodeNext = nodeConnect[nodeHere];
        scrSwitchState(STATE_WALK);
    }
    else if (nodeHere != nodeDest && nodeDest >= OFF_PATH_START)
    {
        if (nodeHere == nodeConnect[nodeDest])
            nodeNext = nodeDest;
        else if (nodeHere < nodeConnect[nodeDest])
            nodeNext = nodeHere + 1;
        else
            nodeNext = nodeHere - 1;
        
        scrSwitchState(STATE_WALK);
    }
    else if (nodeDest > nodeHere)
    {
        nodeNext = nodeHere + 1;
        scrSwitchState(STATE_WALK);
        
        if (nodeHere == NODE_OUT_FRONT_DOOR && nodeNext == NODE_IN_ENTRYWAY)
        {
            scrPetSfx(soundDoorOpen);
            frontDoorOpen = true;
        }
    }
    else if (nodeDest < nodeHere)
    {
        nodeNext = nodeHere - 1;
        scrSwitchState(STATE_WALK);
        
        if (nodeHere == NODE_IN_ENTRYWAY && nodeNext == NODE_OUT_FRONT_DOOR)
        {
            scrPetSfx(soundDoorOpen);
            frontDoorOpen = true;
        }
    }
    else if (nodeDest == nodeHere)
    {
        nodeDest = -1;
        
        if (need == NEED_RETURN_BOOK)
        {
            carrySprite = -1;
            need = NEED_NONE;
        }
        
        if (need == NEED_EAT)
            scrSwitchState(STATE_EAT);
        else if (need == NEED_PREP_FOOD)
            scrSwitchState(STATE_PREP_FOOD);
        else if (need == NEED_SLEEP)
            scrSwitchState(STATE_SLEEP);
        else if (need == NEED_POOP)
            scrSwitchState(STATE_POOP);
        else if (need == NEED_FOOD)
            scrSwitchState(STATE_GET_FOOD);
        else if (need == NEED_READ_SPOT)
            scrSwitchState(STATE_READ);
        else
            scrSwitchSub(SUB_INTERACT);
    }
}
