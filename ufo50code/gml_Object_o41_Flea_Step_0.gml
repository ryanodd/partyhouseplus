if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    
    if (onGround)
    {
        with (o41_Game)
            scrSfx(soundFleaJump, 60);
        
        scrJPlat_Accelerate(id, 0, -4, faceDirection, false);
        hopTimer = 0;
    }
    
    command = false;
}

if (underControl)
    harmful = false;

event_inherited();

if (scrOnScreenEx(48) && onGround && !underControl)
    hopTimer++;

if (hopTimer >= 100)
{
    with (o41_Mini)
    {
        if (x < other.x)
            other.faceDirection = LEFT;
        else
            other.faceDirection = RIGHT;
    }
}

if (hopTimer >= 150)
{
    with (o41_Game)
        scrSfx(soundFleaJump, 60);
    
    hopTimer = 0;
    
    with (o41_Mini)
    {
        if (x < other.x)
            other.faceDirection = LEFT;
        else
            other.faceDirection = RIGHT;
    }
    
    scrJPlat_Accelerate(id, 2, -4, faceDirection, false);
}

if (bounceX > 0)
    faceDirection = RIGHT;

if (bounceX < 0)
    faceDirection = LEFT;
