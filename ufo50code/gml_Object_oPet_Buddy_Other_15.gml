SUB_INIT = 0;
SUB_SLEEP = 1;

if (substate == SUB_INIT)
{
    scrPetSfx(soundFallAsleep);
    need = NEED_NONE;
    sprite_index = sPet_BuddySleep;
    image_speed = 0.05;
    
    if (nodeHere == NODE_IN_LIVING && scrItemActive(ITEM_COUCH))
        tempY = 12;
    
    if (nodeHere == NODE_IN_BEDROOM && scrItemActive(ITEM_BED))
    {
        tempY = 14;
        sprite_index = sPet_BuddySleepBed;
    }
    
    var _nap = true;
    
    if (nodeHere == NODE_IN_BEDROOM)
        _nap = false;
    
    activityTime = rand(SLEEP_TIME_MIN, SLEEP_TIME_MAX);
    
    if (_nap)
        activityTime /= 2;
    
    scrSwitchSub(SUB_SLEEP);
}

if (substate == SUB_SLEEP)
{
    if (stateCounter++ >= activityTime)
    {
        if (nodeHere == NODE_IN_BEDROOM)
        {
            fatigue = max(0, fatigue - fatigueThresh);
            hunger += 50;
        }
        else
        {
            fatigue = max(0, fatigue - (fatigueThresh / 2));
            hunger += 20;
        }
        
        scrSwitchState(STATE_THINK);
    }
}
