event_inherited();

if (scrIRandomRange(0, 10) == 1 && abs(y - (ystart + (fg_bg * 16))) < 0.1 && !place_meeting(x, ystart - (fg_bg * 16), o45__EnemyGeneric) && !place_meeting(x + 16, ystart - (fg_bg * 16), o45__EnemyGeneric))
    fg_bg *= -1;

if (fg_bg == -1)
    y = lerp(y, ystart - 16, 0.05);
else if (fg_bg == 1)
    y = lerp(y, ystart + 16, 0.05);

depth = (camera_get_view_y(view_get_camera(0)) + 216) - y;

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
        
        moveCount = 120 + scrIRandomRange(0, 60);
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
    speed = approach(speed, scrChoose(1, 2), 0.05);
    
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
    speed = approach(speed, scrChoose(1, 2), 0.05);
    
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
    faceLeft = false;
    
    if (scrIRandomRange(0, 2) == 1 && shotsFired == 0)
    {
        obj = instance_create(x + 16, y - 28, o45_eWNade);
        shotsFired = 8;
    }
    else if (!place_meeting(x, y + 16, o45__EnemyGeneric))
    {
        obj = instance_create(x + 16, y - 28, o45_eShotFront);
        obj.bulletSpeed = 1;
        obj.accelerate = 0.05;
    }
    
    state = 0;
    moveCount = 20;
    speed = approach(speed, 0, 0.05);
    shotsFired += 1;
}
else if (state == 4)
{
    faceLeft = false;
    direction = 0;
    speed = approach(speed, scrChoose(1, 2), 0.05);
    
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
    speed = approach(speed, scrChoose(1, 2), 0.05);
    
    if (x < (o45__Game.areaX + 64))
        state = 4;
    else if (moveCount > 0)
        moveCount -= 1;
    else
        state = 0;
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
