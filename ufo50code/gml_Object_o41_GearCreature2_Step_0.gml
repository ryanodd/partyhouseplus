if (disableMovement)
    exit;

event_inherited();

if (scr41_OnScreen(id) && onGround && !underControl)
    hopTimer++;

if (hopTimer == 100)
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
        scrSfx(soundGearCreature2Jump, 30);
    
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
