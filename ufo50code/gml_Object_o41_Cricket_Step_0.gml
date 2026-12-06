if (disableMovement)
    exit;

if (command)
{
    underControl = true;
    
    with (o41_Mini)
        other.faceDirection = faceDirection;
    
    if (onGround)
        hopTimer = 120;
    
    command = false;
}

if (underControl)
    harmful = false;

event_inherited();

if (scr41_OnScreen(id) && onGround && !underControl)
    hopTimer++;

if (hopTimer >= 120)
{
    with (o41_Game)
        scrSfx(soundCricketJump, 60);
    
    hopTimer = 0;
    scrJPlat_Accelerate(id, 1.5, -4, faceDirection, false);
}

if (bounceX > 0)
    faceDirection = RIGHT;

if (bounceX < 0)
    faceDirection = LEFT;
