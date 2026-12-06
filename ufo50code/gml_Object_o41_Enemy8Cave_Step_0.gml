if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    commandStop = !commandStop;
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

timer++;

if (obj.on)
    timer = 0;

if (timer >= 2000)
    hp = 0;

if (commandStop)
{
    mode = STOP;
    deltaX = 0;
    deltaY = 0;
    exit;
}

if (!obj.on && dropTimer <= -50)
{
    var grab = collision_rectangle(bbox_left - 2, (bbox_bottom + ADDITIONAL_HEIGHT) - 16, bbox_right + 2, bbox_bottom + ADDITIONAL_HEIGHT + 2, o41__Pickup, 0, 1);
    
    if (!verify(grab))
        grab = collision_rectangle(bbox_left - 1, (bbox_bottom + ADDITIONAL_HEIGHT) - 16, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT + 2, o41__PickupCreature, 0, 1);
    
    if (verify(grab))
    {
        if (grab.type == o41_Enemy8Egg || grab.type == o41_Enemy8Baby || grab.type == o41_Enemy8Cave)
            grab = -4;
    }
    
    if (verify(grab))
    {
        if (scr41_OnScreen(id))
        {
            with (o41_Game)
                scrSfx(soundEnemyPickUp, 30);
        }
        
        scr41_ObjectCopy(grab, obj);
        
        with (grab)
            instance_destroy();
        
        with (obj)
        {
            willExplode = true;
            fragile = true;
            spawnObj = o41_Enemy8Egg;
            
            if (category == other.CAT_CREATURE)
                spawnShiftY = -8;
            else
                spawnShiftY = 0;
            
            if (asymmetrical)
                spawnShiftX = -8;
            else
                spawnShiftX = 0;
        }
        
        dropTimer = 150;
        driftTimer = 0;
        mode = STOP;
    }
    else
    {
        var mini = collision_rectangle(bbox_left - 1, (bbox_bottom + ADDITIONAL_HEIGHT) - 16, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT + 2, o41_Mini, 0, 1);
        
        if (verify(mini))
        {
            if (global.mmObj.on)
            {
                with (o41_Game)
                    scrSfx(soundEnemyPickUp, 60);
                
                scr41_ObjectCopy(global.mmObj, obj);
                scr41_ObjectClear(global.mmObj);
                
                with (obj)
                {
                    willExplode = true;
                    fragile = true;
                    spawnObj = o41_Enemy8Egg;
                    spawnScript = -4;
                    
                    if (category == other.CAT_CREATURE)
                        spawnShiftY = -8;
                    else
                        spawnShiftY = 0;
                    
                    if (asymmetrical)
                        spawnShiftX = -8;
                    else
                        spawnShiftX = 0;
                }
                
                dropTimer = 150;
                driftTimer = 0;
                mode = STOP;
            }
        }
    }
}

var wallBelow = instance_place(x, y + 32, oJPlat___Wall);

if (!onGround && !wallBelow)
{
    dropTimer--;
    
    if (dropTimer == 0)
    {
        if (scrOnScreenEx(32))
        {
            with (o41_Game)
                scrSfx(soundEnemy8Drop, 30, false, false);
        }
        
        moveDirection = scrChoose(0, 180);
        driftTimer = 0;
        var drop = scr41_ObjectThrow(obj, scrQuantize(x + obj.shiftX, 8), y + obj.shiftY, 0, 0, faceDirection);
        
        if (verify(drop))
        {
            drop.owner = id;
            drop.throwDamage += 2;
            scrJPlat_ObjectExitWall(drop, true);
        }
        
        scr41_ObjectClear(obj);
    }
}

if (obj.on)
{
    mode = STOP;
    driftTimer++;
    
    if (driftTimer >= 50)
    {
        moveDirection = scrChoose(90, (faceDirection * -45) + 90, (faceDirection * -45) + 90);
        driftTimer = 0;
    }
}
else if (reset)
{
    mode = STOP;
    driftTimer++;
    
    if (driftTimer >= 50)
    {
        moveDirection = scrChoose(90, (faceDirection * -45) + 90, (faceDirection * -45) + 90);
        driftTimer = 0;
        reset++;
        
        if (reset >= 4)
            reset = false;
    }
}
else if (!onGround)
{
    mode = STOP;
    driftTimer++;
    
    if (driftTimer >= 50 && instance_exists(obj))
    {
        moveDirection = scrChoose(270, (faceDirection * 45) + 270, (faceDirection * 45) + 270);
        driftTimer = 0;
    }
}
else
{
    mode = PATROL;
    driftTimer++;
    deltaY = 0;
    
    if (driftTimer >= 250)
    {
        reset = true;
        driftTimer = 0;
    }
}

if (deltaX < 0 && (x - 8) <= 0)
{
    faceDirection = RIGHT;
    moveDirection = 180 - moveDirection;
    
    if (moveDirection < 0)
        moveDirection += 360;
}

if (deltaX > 0 && (x + 8) >= room_width)
{
    faceDirection = LEFT;
    moveDirection = 180 - moveDirection;
    
    if (moveDirection < 0)
        moveDirection += 360;
}

if (mode == STOP)
{
    if (deltaX < 0 && collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom, oJPlat___Wall, 0, 1))
    {
        faceDirection = RIGHT;
        moveDirection = 180 - moveDirection;
        
        if (moveDirection < 0)
            moveDirection += 360;
    }
    
    if (deltaX > 0 && collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom, oJPlat___Wall, 0, 1))
    {
        faceDirection = LEFT;
        moveDirection = 180 - moveDirection;
        
        if (moveDirection < 0)
            moveDirection += 360;
    }
    
    scrJPlat_Accelerate(id, 0.8 * dcos(moveDirection), -0.8 * dsin(moveDirection), 1, false);
    
    if (verify(scr41_ObjectGetRider(id)))
    {
        if (deltaY < 0)
            deltaY = 0;
    }
    
    if (deltaX < 0)
        faceDirection = LEFT;
    
    if (deltaX > 0)
        faceDirection = RIGHT;
}
