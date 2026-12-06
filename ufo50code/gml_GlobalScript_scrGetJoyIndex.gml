function scrGetJoyIndex(arg0)
{
    if (arg0 == 32781)
        return global.JOY_UP_INDEX;
    
    if (arg0 == 32782)
        return global.JOY_DOWN_INDEX;
    
    if (arg0 == 32783)
        return global.JOY_LEFT_INDEX;
    
    if (arg0 == 32784)
        return global.JOY_RIGHT_INDEX;
    
    if (arg0 == 32769)
        return global.JOY_FACE1_INDEX;
    
    if (arg0 == 32770)
        return global.JOY_FACE2_INDEX;
    
    if (arg0 == 32771)
        return global.JOY_FACE3_INDEX;
    
    if (arg0 == 32772)
        return global.JOY_FACE4_INDEX;
    
    if (arg0 == 32773)
        return global.JOY_SHOULDERL_INDEX;
    
    if (arg0 == 32774)
        return global.JOY_SHOULDERR_INDEX;
    
    if (arg0 == 32775)
        return global.JOY_SHOULDERLB_INDEX;
    
    if (arg0 == 32776)
        return global.JOY_SHOULDERRB_INDEX;
    
    if (arg0 == 32777)
        return global.JOY_SELECT_INDEX;
    
    if (arg0 == 32778)
        return global.JOY_START_INDEX;
    
    return global.JOY_UNKNOWN_INDEX;
}
