function scr13_SightCheck(arg0, arg1, arg2)
{
    targetList = false;
    var targetIndex = 0;
    
    with (o13_Robber)
    {
        other.targetList[targetIndex] = id;
        targetIndex++;
    }
    
    with (o13_Officer)
    {
        if (id != other.id && (dizzyTimer || hp < 0))
        {
            other.targetList[targetIndex] = id;
            targetIndex++;
        }
    }
    
    with (o13__Thrown)
    {
        other.targetList[targetIndex] = id;
        targetIndex++;
    }
    
    with (o13_Alerter)
    {
        other.targetList[targetIndex] = id;
        targetIndex++;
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
            
            if (target.type == OBJ_CHARACTER)
            {
                if (target.objIndex != -4 && target.deltaX == 0 && target.deltaY == 0)
                {
                    if (endY < (target.bbox_top + 16))
                    {
                        if (!target.objLure)
                            onlyHitCarriedObject = true;
                    }
                }
            }
            
            var friendInWay = -4;
            
            for (var i = 0; i < ds_list_size(o13_Game.teamList[2]); i++)
            {
                var friend = ds_list_find_value(o13_Game.teamList[2], i);
                
                if (instance_exists(friend))
                {
                    if (friend != target && friend != id && friend.hp > 0)
                    {
                        friendInWay = collision_line(startX, startY, endX, endY, friend, 0, 1);
                        
                        if (instance_exists(friendInWay))
                            break;
                    }
                }
            }
            
            var wallInWay = collision_line(startX, startY, endX, endY, oJPlat___Wall, 0, 1);
            var platInWay = collision_line(startX, startY, endX, endY, o13_JumpThru, 0, 1);
            var hiddenUnderWall = -4;
            
            if (target.type == OBJ_CHARACTER)
            {
                hiddenUnderWall = collision_line(startX, startY - 12, endX, endY - 12, oJPlat___Wall, 0, 1);
                
                if (sawPlayer >= SIGHT_MEMORY || point_distance(x, y, chaseTargetX, chaseTargetY) <= 96)
                    hiddenUnderWall = -4;
            }
            
            var hiddenInsideObject = false;
            
            if (target.type == OBJ_CHARACTER)
            {
                if (target.hiddenInObj && !target.inRoll && !target.postRoll)
                    hiddenInsideObject = true;
            }
            
            if (!onlyHitCarriedObject && !instance_exists(friendInWay) && !instance_exists(wallInWay) && !instance_exists(platInWay) && !instance_exists(hiddenUnderWall) && !hiddenInsideObject)
                return target;
        }
    }
    
    return -4;
}
