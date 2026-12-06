if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    
    if (onGround)
    {
        scrJPlat_Accelerate(id, 0, -4, faceDirection, false);
        hopTimer = 0;
    }
    
    command = false;
}

if (underControl)
    harmful = false;

event_inherited();

if (scr41_OnScreen(id) && onGround && !underControl)
    hopTimer++;

if (hopTimer >= 150)
{
    with (o41_Game)
        scrSfx(soundEnemy1Jump, 30, false, false);
    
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
