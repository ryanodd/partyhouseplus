if (disableMovement)
    exit;

repeat (4)
{
    var pickup = collision_rectangle(bbox_left - 1, bbox_top, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, o41__Pickup, 0, 1);
    
    if (verify(pickup))
    {
        if (pickup.vulnerable && pickup.hp == 1)
        {
            with (o41_Game)
                mute(soundTardigradeSpin);
            
            pickup.hp = 0;
        }
    }
    
    var bigblock = collision_rectangle(bbox_left - 1, bbox_top, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, o41__WallBreakable, 0, 1);
    
    if (verify(bigblock))
    {
        if (bigblock.hp == 2)
        {
            with (o41_Game)
                mute(soundTardigradeSpin);
            
            bigblock.hp = 0;
        }
    }
}

with (o41__Thrown)
{
    ignoreFloor = false;
    
    if (collision_rectangle(bbox_left - 4, bbox_top, bbox_right + 4, bbox_bottom + 4, o41_Tardigrade, 0, 1))
        ignoreFloor = true;
}

event_inherited();

if (verify(o41_Mini) && verify(spring))
{
    if (o41_Mini.hitSpring == spring)
    {
        subFlag = 4;
        stunTimer = 0;
    }
}

if (bbox_left < 0)
{
    faceDirection = RIGHT;
    
    if (deltaX < 0)
        deltaX = 0;
}

if (bboxRight() > room_width)
{
    faceDirection = LEFT;
    
    if (deltaX > 0)
        deltaX = 0;
}

if (subFlag == 0)
{
    timer++;
    mode = STOP;
    harmful = true;
    ignoreThrown = false;
    
    if (timer == 40 || timer == 80 || timer == 120 || timer == 160 || timer == 200)
    {
        with (o41_Game)
            scrSfx(soundTardigradeShoot[scrIRandomRange(0, 3)], 60);
        
        var bubble = instance_create(x + (48 * faceDirection), y + 13, o41_TardigradeBubble);
        
        if (verify(bubble))
            bubble.deltaX = faceDirection * (1 + (timer / 40));
    }
    
    if (timer >= 280)
    {
        subFlag = 1;
        
        if (verify(o41_Mini))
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
    timer++;
    
    if (timer <= 320)
        harmful = false;
    else
        harmful = true;
    
    ignoreThrown = false;
    mode = STOP;
    
    if (timer >= 360)
    {
        if (scrOnScreenEx(64))
        {
            with (o41_Game)
                scrSfx(soundTardigradeSpin, 60);
        }
        
        subFlag = 2;
    }
}

if (subFlag == 2)
{
    timer++;
    harmful = true;
    ignoreThrown = false;
    mode = PATROL;
    
    if (timer >= 440)
        subFlag = 3;
}

if (subFlag == 3)
{
    timer++;
    mode = STOP;
    harmful = true;
    ignoreThrown = false;
    
    if (timer >= 480)
    {
        subFlag = 0;
        timer = scrIRandomRange(-32, 64);
        
        if (verify(o41_Mini))
        {
            if (o41_Mini.x < x)
                faceDirection = LEFT;
            else
                faceDirection = RIGHT;
        }
    }
}

if (subFlag == 4)
{
    stunTimer++;
    mode = STOP;
    harmful = false;
    ignoreThrown = true;
    
    with (weakpoint)
    {
        var pickup = collision_rectangle(bbox_left - 1, bbox_top - 1, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, o41__Pickup, 0, 1);
        
        if (verify(pickup))
        {
            if (pickup.vulnerable && pickup.hp == 1)
                pickup.hp = 0;
        }
        
        var bigblock = collision_rectangle(bbox_left - 1, bbox_top - 1, bbox_right + 1, bbox_bottom + ADDITIONAL_HEIGHT, o41__WallBreakable, 0, 1);
        
        if (verify(bigblock))
        {
            if (bigblock.hp == 2)
                bigblock.hp = 0;
        }
    }
    
    if (stunTimer >= 240)
    {
        subFlag = 0;
        stunTimer = 0;
        
        if (verify(o41_Mini))
        {
            if (o41_Mini.x < x)
                faceDirection = LEFT;
            else
                faceDirection = RIGHT;
            
            if (scr41_ObjectGetRider(id) == o41_Mini.id)
            {
                with (o41_Game)
                {
                    mute(soundTardigradeSpin);
                    scrSfx(soundSpring, 50);
                }
                
                o41_Mini.deltaY = -o41_Mini.JUMP_STRENGTH * 2;
                o41_Mini.fallTimer = 0;
            }
        }
    }
}
