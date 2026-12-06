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
            
            throwTimer = 0;
            
            if (obj.poisoned)
                poisoned = true;
            
            if (verify(o41_Mini))
            {
                if (o41_Mini.x < x)
                    faceDirection = LEFT;
                else
                    faceDirection = RIGHT;
            }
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
        
        if (verify(o41_Mini))
        {
            if (o41_Mini.x < x)
                faceDirection = LEFT;
            else
                faceDirection = RIGHT;
        }
    }
    
    throwTimer++;
    
    if (throwTimer >= 200)
        event_user(0);
}
