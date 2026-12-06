if (disableMovement)
    exit;

if (command && onGround)
{
    underControl = true;
    hopTimer = 200;
    command = false;
}

if (underControl)
    harmful = false;

event_inherited();

if (onGround && !underControl)
    hopTimer++;

if (hopTimer >= 200)
{
    if (scr41_OnScreen(id))
    {
        with (o41_Game)
            scrSfx(soundEnemy6Jump, 34, false, false);
    }
    
    hopTimer = 0;
    scrJPlat_Accelerate(id, 0, -6, 0, false);
}
