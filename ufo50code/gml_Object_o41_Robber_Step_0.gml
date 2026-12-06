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
    ignoreThrown = true;
    
    if (throwTimer < 0)
    {
        mode = STOP;
        throwTimer++;
    }
    
    if (throwTimer >= 0 && scr41_OnScreen(id))
    {
        if (!underControl)
            mode = PATROL;
        
        var grab = scr41_ObjectGetRect(bbox_left - 2, bbox_top - 2, bbox_right + 2, bbox_bottom + ADDITIONAL_HEIGHT + 2);
        
        if (verify(grab))
        {
            var ch;
            
            if (grab.object_index == o41__Thrown)
                ch = grab.carryHeight + CARRY_HEIGHT_ADJUST;
            else
                ch = grab.carryHeight + CARRY_HEIGHT_ADJUST;
            
            var wallAbove = collision_rectangle(bbox_left, bbox_top - ch, bbox_right, bbox_bottom, oJPlat___Wall, 0, 0);
            var enoughRoom;
            
            if (verify(wallAbove) && wallAbove != scr41_ObjectGetRider(id))
                enoughRoom = false;
            else
                enoughRoom = true;
            
            if (!enoughRoom)
            {
                ignoreThrown = false;
            }
            else
            {
                with (o41_Game)
                {
                    mute(soundObjectThrow);
                    scrSfx(soundEnemyPickUp, 30);
                }
                
                scr41_ObjectCopy(grab, obj);
                
                with (grab)
                    instance_destroy();
                
                throwTimer = 0;
                
                if (obj.poisoned)
                    poisoned = true;
            }
        }
    }
}
else
{
    if ((throwTimer % 50) == 0)
    {
        with (o41_Mini)
        {
            if (x < other.x)
                other.faceDirection = LEFT;
            else
                other.faceDirection = RIGHT;
        }
    }
    
    MOVE_SPEED = 0.4;
    
    if (!underControl)
        mode = PATROL;
    
    if (throwTimer >= 150 && !underControl)
    {
        deltaX = 0;
        mode = STOP;
    }
    
    ignoreThrown = false;
    throwTimer++;
    
    if (throwTimer >= 200)
        event_user(0);
}
