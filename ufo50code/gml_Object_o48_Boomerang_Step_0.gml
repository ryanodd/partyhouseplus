if (pause)
{
    pause--;
    exit;
}

if (disabled)
    exit;

event_inherited();
scrSfx(soundBoomerang, 20, true, false);

if (distanceTraveled >= 112)
    returning = true;

if (returning && verify(o48_Spaceman))
{
    var playerX = o48_Spaceman.x;
    var playerY = o48_Spaceman.y - 8;
    var dir = point_direction(x, y, playerX, playerY);
    dir = scrQuantize(dir, 45);
    xSpeed += (0.5 * dcos(dir));
    ySpeed += (-0.5 * dsin(dir));
}

if (xSpeed != 0 && ySpeed != 0)
    maxSpeed = 2;
else
    maxSpeed = 3;

xSpeed = min(xSpeed, maxSpeed);
xSpeed = max(xSpeed, -maxSpeed);
ySpeed = min(ySpeed, maxSpeed);
ySpeed = max(ySpeed, -maxSpeed);

if (!returning)
{
    var hitWall = instance_place(x, y, o48__Obstacle);
    
    if (verify(hitWall))
    {
        if (hitWall.object_index == o48_LogVerticalObstacle && xSpeed == 0 && x == (hitWall.x + 8))
            hitWall = -4;
    }
    
    if (verify(hitWall))
    {
        var shell = instance_place(x, y, o48_Shell);
        
        if (hitWall.object_index == o48_SquareWall && verify(shell))
        {
            if ((shell.faceDirection == shell.LEFT || shell.faceDirection == shell.RIGHT) && ySpeed == 0 && y == (o48_Shell.y + 8))
                hitWall = -4;
            
            if ((shell.faceDirection == shell.UP || shell.faceDirection == shell.DOWN) && xSpeed == 0 && x == shell.x)
                hitWall = -4;
        }
    }
    
    if (verify(hitWall) || !scr48_OnScreen(8, 8, 8, 8))
    {
        xSpeed = 0;
        ySpeed = 0;
        returning = true;
    }
}

if (canGrab)
{
    var grab = instance_place(x, y, o48_Resource);
    
    if (verify(grab))
    {
        resources[grab.image_index]++;
        
        with (grab)
            instance_destroy();
        
        pause = 3;
    }
    
    grab = instance_place(x, y, o48_HealthUpgrade);
    
    if (verify(grab))
    {
        healthUpgrades++;
        
        with (grab)
            instance_destroy();
        
        pause = 3;
    }
    
    grab = instance_place(x, y, o48_Bait);
    
    if (verify(grab))
    {
        meat++;
        
        with (grab)
            instance_destroy();
        
        pause = 3;
    }
    
    grab = instance_place(x, y, o48_TreasureMap);
    
    if (verify(grab))
    {
        mapParts++;
        
        with (grab)
            instance_destroy();
        
        pause = 3;
    }
    
    grab = instance_place(x, y, o48_Item);
    
    if (verify(grab) && itemType == -1)
    {
        itemType = grab.image_index;
        
        with (grab)
            instance_destroy();
        
        pause = 3;
    }
}
