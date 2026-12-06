function scr13_AutoFireCheck(arg0, arg1, arg2, arg3)
{
    targetList = false;
    var targetIndex = 0;
    
    with (o13__Character)
    {
        if (id != other.id && team != arg3)
        {
            other.targetList[targetIndex] = id;
            targetIndex++;
        }
    }
    
    with (o13__Thrown)
    {
        if (id != other.id && objLure)
        {
            other.targetList[targetIndex] = id;
            targetIndex++;
        }
    }
    
    if (is_array(targetList))
    {
        var startX = x + arg0;
        var startY = y + arg1;
        var r = AUTO_FIRE_RANGE;
        var endX = startX + (r * dcos(arg2));
        var endY = startY - (r * dsin(arg2));
        var target = -4;
        
        for (var i = 0; i < array_length(targetList); i++)
        {
            var newTarget = collision_line(startX, startY, endX, endY, targetList[i], 0, 1);
            
            if (instance_exists(target) && instance_exists(newTarget))
            {
                var distNewTarget = point_distance(startX, startY, newTarget.x, newTarget.y);
                var distTarget = point_distance(startX, startY, target.x, target.y);
                
                if (distNewTarget < distTarget)
                    target = newTarget;
            }
            else if (instance_exists(newTarget))
            {
                target = newTarget;
            }
        }
        
        if (instance_exists(target))
        {
            if (target.type == OBJ_CHARACTER)
                r = point_distance(startX, startY, target.x, target.y - 8);
            else
                r = point_distance(startX, startY, target.x + 8, target.y + 8);
            
            endX = startX + (r * dcos(arg2));
            endY = startY - (r * dsin(arg2));
            var onlyHitCarriedObject = false;
            
            if (o13_Game.numPlayers == 2)
            {
                if (target.objIndex != -4 && target.type == OBJ_CHARACTER)
                {
                    if (endY < (target.bbox_top + 16))
                    {
                        if (!target.objLure && !target.hiddenInObj)
                            onlyHitCarriedObject = true;
                    }
                }
            }
            
            if (o13_Game.numPlayers == 1 && team == 2)
            {
                if (target.objIndex != -4 && target.type == OBJ_CHARACTER && target.deltaX == 0 && target.deltaY == 0 && !target.hiddenInObj)
                {
                    if (endY < (target.bbox_top + 16))
                    {
                        if (!target.objLure)
                            onlyHitCarriedObject = true;
                    }
                }
            }
            
            var friendInWay = -4;
            
            if (arg3 && friendlyFire == false)
            {
                for (var i = 0; i < ds_list_size(o13_Game.teamList[arg3]); i++)
                {
                    var friend = ds_list_find_value(o13_Game.teamList[arg3], i);
                    friendInWay = collision_line(startX, startY, endX, endY, friend, 0, 1);
                    
                    if (instance_exists(friendInWay))
                        break;
                }
            }
            
            var wallInWay = collision_line(startX, startY, endX, endY, oJPlat___Wall, 0, 1);
            var platInWay = collision_line(startX, startY, endX, endY, o13_JumpThru, 0, 1);
            
            if (type == OBJ_CHARACTER && sawPlayer)
                platInWay = -4;
            
            var hiddenUnderWall = -4;
            
            if (type == OBJ_CHARACTER)
            {
                if (controller == 0)
                {
                    hiddenUnderWall = collision_line(startX, startY - 12, endX, endY - 12, oJPlat___Wall, 0, 1);
                    
                    if (sawPlayer >= SIGHT_MEMORY && sawPlayerID == target)
                        hiddenUnderWall = -4;
                }
            }
            
            var hiddenInsideObject = false;
            
            if (target.type == OBJ_CHARACTER)
            {
                if (target.hiddenInObj && !target.inRoll && !target.postRoll)
                {
                    if (type == OBJ_CHARACTER && sawPlayer <= (SIGHT_MEMORY - 1))
                        hiddenInsideObject = true;
                    else if (type != OBJ_CHARACTER)
                        hiddenInsideObject = true;
                }
            }
            
            if (!onlyHitCarriedObject && !instance_exists(friendInWay) && !instance_exists(wallInWay) && !instance_exists(platInWay) && !instance_exists(hiddenUnderWall) && !hiddenInsideObject)
                return target;
        }
    }
    
    return -4;
}
