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
    
    command = false;
    timer = 0;
    subFlag = 0;
}

if (underControl)
    harmful = false;

event_inherited();
rider = scr41_ObjectGetRider(id);
MOVE_SPEED = 1.2;
TURN_AT_EDGE = true;
image_speed = 0.2;

if (!underControl)
    timer++;

if (timer == 120)
{
    if (!scr41_OnScreen(id))
    {
        timer = scrIRandomRange(-32, 64);
    }
    else
    {
        subFlag = 1;
        
        if (verify(o41_Mini) && !verify(rider))
        {
            if (o41_Mini.x < x)
                faceDirection = LEFT;
            else
                faceDirection = RIGHT;
        }
    }
}

if (subFlag == 1)
{
    MOVE_SPEED = 0;
    
    if (timer >= 200)
    {
        with (o41_Game)
            scrSfx(soundRoachRun, 60);
        
        subFlag = 2;
    }
}

if (subFlag == 2)
{
    MOVE_SPEED = 10;
    
    if (timer >= 280)
    {
        subFlag = 0;
        timer = scrIRandomRange(-32, 64);
    }
}

if (subFlag == 2)
{
    repeat (4)
    {
        var pickup = collision_rectangle(bbox_left - 1, bbox_top, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, o41__Pickup, 0, 1);
        
        if (verify(pickup))
        {
            if (pickup.vulnerable && pickup.hp == 1)
                pickup.hp = 0;
        }
        
        var bigblock = collision_rectangle(bbox_left - 1, bbox_top, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, o41__WallBreakable, 0, 1);
        
        if (verify(bigblock))
        {
            if (bigblock.hp == 2)
                bigblock.hp = 0;
        }
    }
}
