if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    
    with (o41_Mini)
        other.faceDirection = faceDirection;
    
    if (mode == PATROL)
        mode = STOP;
    else
        mode = PATROL;
    
    if (verify(obj))
    {
        if (obj.on)
            throwTimer = 200;
    }
    
    command = false;
}

if (underControl)
    harmful = false;

event_inherited();

if (!verify(obj))
{
    instance_destroy();
    exit;
}

if (!obj.on)
{
    MOVE_SPEED = 0.6;
    
    if (!underControl)
        mode = PATROL;
    
    ignoreThrown = true;
    
    if (throwTimer < 0)
        throwTimer++;
    
    if (throwTimer >= 0 && scr41_OnScreen(id))
    {
        var grab = scr41_ObjectGetRect(bbox_left - 2, bbox_top - 2, bbox_right + 2, bbox_bottom + ADDITIONAL_HEIGHT + 2);
        
        if (verify(grab))
        {
            if (grab.object_index == o41_Tardigrade || grab.object_index == o41_TardigradeWeakPoint)
                exit;
            
            if (grab.object_index == o41_GearFaceBoss || grab.object_index == o41_GearFaceHead)
                exit;
            
            if (scr41_OnScreen(id))
            {
                with (o41_Game)
                    scrSfx(soundEnemy9Eat, 30, false, false);
            }
            
            scr41_ObjectCopy(grab, obj);
            
            with (grab)
                instance_destroy();
            
            if (obj.type == o41_ArmyAnt || obj.type == o41_ArmyAntAtWar)
            {
                var _temp = instance_create(-16, -16, o41_Meta);
                scr41_ObjectCopy(_temp, obj);
                
                with (_temp)
                    instance_destroy();
            }
            
            throwTimer = 0;
            
            if (obj.poisoned)
                poisoned = true;
        }
    }
}
else
{
    MOVE_SPEED = 0.4;
    
    if (!underControl)
        mode = PATROL;
    
    ignoreThrown = false;
    
    if (throwTimer >= 150 && !underControl)
    {
        deltaX = 0;
        mode = STOP;
    }
    
    throwTimer++;
    
    if (throwTimer >= 200)
        event_user(0);
}
