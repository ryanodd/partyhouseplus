function scr29_ElevatorAdd(arg0, arg1)
{
    if (!instance_exists(arg0) || !instance_exists(arg1))
        return false;
    
    var redundant = false;
    
    if (!ds_list_empty(arg1.passengerList))
    {
        var i = arg1.passengerNum - 1;
        
        while (i >= 0)
        {
            if (arg0 == ds_list_find_value(arg1.passengerList, i))
                redundant = true;
            
            i--;
        }
    }
    
    if (!redundant)
    {
        ds_list_set(arg1.passengerList, arg1.passengerNum, arg0);
        arg1.passengerNum++;
        
        if ((!collision_rectangle(arg0.bbox_left, arg0.bbox_bottom, arg0.bbox_right, arg0.bbox_bottom + 1, o29_Block, false, true) && !collision_rectangle(arg0.bbox_left, arg0.bbox_bottom, arg0.bbox_right, arg0.bbox_bottom + 1, o29_SmallBlock, false, true) && !collision_rectangle(arg0.bbox_left, arg0.bbox_bottom, arg0.bbox_right, arg0.bbox_bottom + 1, o29_LaserRight, false, true) && !collision_rectangle(arg0.bbox_left, arg0.bbox_bottom, arg0.bbox_right, arg0.bbox_bottom + 1, o29_LaserLeft, false, true)) || arg1.targetHeight == arg1.bottomHeight)
        {
            arg1.weight++;
            return true;
        }
        else
        {
            return false;
        }
    }
    else
    {
        return true;
    }
}
