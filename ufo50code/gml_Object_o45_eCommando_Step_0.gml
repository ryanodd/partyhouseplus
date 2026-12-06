event_inherited();
lifeCount--;

if (lifeCount <= 0)
    state = 6;

if (state == 0)
{
    speed = 0;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (shotsFired > 5)
    {
        shotsFired = 0;
        
        if (rand(1, 2) == 1)
            state = 4;
        else
            state = 5;
        
        moveCount = 120;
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
    speed = 1;
    
    if (x >= (origX + runDist))
    {
        x = origX + runDist;
        state = 0;
        moveCount = 60;
        speed = 0;
    }
}
else if (state == 2)
{
    faceLeft = true;
    direction = 180;
    speed = 1;
    
    if (x <= (origX - runDist))
    {
        x = origX - runDist;
        state = 0;
        moveCount = 60;
        speed = 0;
    }
}
else if (state == 3)
{
    if (scrOnScreenEx(0))
    {
        with (o45__Game)
            scrSfx(soundEnemyShotBurst, 50);
        
        obj = instance_create(x - 8, y - 22, o45_eShotFront);
        obj.bulletSpeed = 3;
    }
    
    sprite_index = s45_eCommandoShoot;
    faceLeft = false;
    state = 0;
    moveCount = 20;
    speed = 0;
    shotsFired += 1;
}
else if (state == 4)
{
    faceLeft = false;
    direction = 0;
    speed = 1;
    
    if (x > ((o45__Game.areaX + o45__Game.areaWidth) - 64))
        state = 5;
    else if (moveCount > 0)
        moveCount -= 1;
    else
        state = 0;
}
else if (state == 5)
{
    faceLeft = true;
    direction = 180;
    speed = 1;
    
    if (x < (o45__Game.areaX + 64))
        state = 4;
    else if (moveCount > 0)
        moveCount -= 1;
    else
        state = 0;
}
else if (state == 6)
{
    if (speed == 0)
    {
        if (x > (o45__Game.areaX + (o45__Game.areaWidth * 0.5)))
            direction = 0;
        else
            direction = 180;
        
        speed = 1;
    }
    
    if (x < (o45__Game.areaX - 32) || x > (o45__Game.areaX + o45__Game.areaWidth + 32))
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

if (speed == 0 && sprite_index != s45_eCommandoShoot)
    sprite_index = s45_eCommando;
else if (speed > 0)
    sprite_index = s45_eCommandoWalk;
