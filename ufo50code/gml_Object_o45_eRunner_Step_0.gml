event_inherited();

if (state == 0)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (shotsFired > 0)
    {
        if (direction == 0)
            state = 4;
        else
            state = 5;
    }
    else
    {
        state = 3;
    }
}
else if (state == 1)
{
    faceLeft = false;
    direction = 0;
    speed = 2;
    
    if (x >= (origX + runDist))
    {
        x = origX + runDist;
        state = 0;
        moveCount = 60;
        speed = 0;
    }
    else if (x == (o45__Game.areaX - 16))
    {
        z = 8;
        zVel = 2;
        grav = 0.1;
    }
}
else if (state == 2)
{
    faceLeft = true;
    direction = 180;
    speed = 2;
    
    if (x <= (origX - runDist))
    {
        x = origX - runDist;
        state = 0;
        moveCount = 60;
        speed = 0;
    }
    else if (x == (o45__Game.areaX + o45__Game.areaWidth + 16))
    {
        z = 8;
        zVel = 2;
        grav = 0.1;
    }
}
else if (state == 3)
{
    if (scrOnScreenEx(0))
    {
        with (o45__Game)
            scrSfx(soundEnemyShotNormal, 80, false, false);
        
        instance_create(x + 4, y - 22, o45_eShotFront);
    }
    
    faceLeft = false;
    state = 0;
    moveCount = 120;
    speed = 0;
    shotsFired += 1;
}
else if (state == 4)
{
    faceLeft = false;
    direction = 0;
    speed = 2;
    
    if (x > (o45__Game.areaX + o45__Game.areaWidth + 16))
        instance_destroy();
}
else if (state == 5)
{
    faceLeft = true;
    direction = 180;
    speed = 2;
    
    if (x < (o45__Game.areaX - 16))
        instance_destroy();
}

if (z > 0)
{
    if (zVel > -4)
        zVel -= grav;
    
    z += zVel;
    
    if (z <= 0)
    {
        if (abs(zVel) < 1)
        {
            z = 0;
            zVel = 0;
        }
    }
}

if (speed == 0)
    sprite_index = s45_eng_eRunner;
else if (z > 0)
    sprite_index = s45_eng_eRunnerJump;
else
    sprite_index = s45_eng_eRunnerWalk;
