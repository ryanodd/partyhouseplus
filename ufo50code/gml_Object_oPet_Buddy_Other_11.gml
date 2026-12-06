SUB_INIT = 0;
SUB_WALK = 1;

if (substate == SUB_INIT)
{
    if (nodeNext == -1)
    {
        scrSwitchState(STATE_THINK);
        exit;
    }
    
    speed = WALK_SPEED;
    sprite_index = sPet_Buddy;
    image_speed = 0;
    scrSwitchSub(SUB_WALK);
}
else if (substate == SUB_WALK)
{
    stateCounter++;
    var animToggle = floor(stateCounter / 20) % 2;
    
    if (abs(hspeed) > abs(vspeed))
    {
        if (hspeed < 0)
            dir = DIR_LEFT;
        else
            dir = DIR_RIGHT;
    }
    else if (vspeed < 0)
    {
        dir = DIR_UP;
    }
    else
    {
        dir = DIR_DOWN;
    }
    
    image_index = (dir * 4) + 2 + animToggle;
    var _nodeID = nodeID[nodeNext];
    
    if (instance_exists(_nodeID))
    {
        direction = point_direction(x, y, _nodeID.x, _nodeID.y);
        
        if (point_distance(x, y, _nodeID.x, _nodeID.y) <= 1)
        {
            if ((nodeHere == NODE_OUT_FRONT_DOOR && nodeNext == NODE_IN_ENTRYWAY) || (nodeHere == NODE_IN_ENTRYWAY && nodeNext == NODE_OUT_FRONT_DOOR))
            {
                scrPetSfx(soundDoorClose);
                frontDoorOpen = false;
            }
            
            nodeHere = nodeNext;
            x = _nodeID.x;
            y = _nodeID.y;
            nodeNext = -1;
            hunger += STAT_INCREASE;
            
            if (poop > 0)
                poop += STAT_INCREASE;
            
            fatigue += STAT_INCREASE;
            
            for (var i = 1; i <= global.NUM_LIBRARY_GAMES; i++)
                itemCooldown[i] = max(0, itemCooldown[i] - 1);
            
            if (itemCooldown[ITEM_GOLF_BALL] == 0)
            {
                with (item[ITEM_GOLF_BALL])
                    active = true;
            }
            
            interacted = false;
            scrSwitchState(STATE_THINK);
        }
    }
}
