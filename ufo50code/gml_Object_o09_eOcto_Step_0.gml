if (state == -99)
{
    xVel = sin(moveCount + 1.5707963267948966) * 0.2;
    moveCount += 0.2;
    x += xVel;
    vspeed = 2;
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 216))
        instance_destroy();
}
else if (state == -1)
{
    if (y <= 1360)
    {
        speed = 0;
        alarm[1] = 60;
        state = 0;
    }
}
else if (state == 0)
{
    yVel = sin(moveCount + 1.5707963267948966) * 0.2;
    moveCount += 0.2;
    
    if (shootCount > 0)
    {
        shootCount -= 1;
    }
    else
    {
        state = 1;
        shootCount = 60;
    }
    
    y += yVel;
}
else if (state == 1)
{
    if (shootCount > 0)
        shootCount -= 1;
    else
        state = 2;
}
else if (state == 2)
{
    if (waterCount > 0)
    {
        waterCount -= 1;
    }
    else
    {
        with (o09__Game)
            scrSfx(soundOctoShoot, 50);
        
        obj = instance_create(x, y, o09_iInkBall);
        obj.spinning = true;
        obj.thrower = id;
        obj.throwerCount = 20;
        obj.grav = 0;
        obj.x = x - 8;
        obj.hspeed = -4;
        obj.faceLeft = true;
        obj.y = y + 132;
        obj.z = 4;
        waterCount = waterCountMax;
        waterNum += 1;
    }
    
    if (waterNum >= 4)
    {
        state = 0;
        shootCount = shootCountMax;
        waterNum = 0;
    }
}
else if (state == 10)
{
    if (shootCount < 60)
        shootCount = 60;
    
    waterNum = 0;
    y = origY;
    
    if (hspeed > -2)
        hspeed -= 0.2;
    
    if (x < origX)
    {
        x = origX;
        
        if (hp < 1)
        {
            with (o09__Game)
                scrSfx(soundOctoDie, 75);
            
            with (o09__eGrunt)
            {
                if (hp > 0)
                {
                    if (animState == UnknownEnum.Value_16 || animState == UnknownEnum.Value_13 || animState == UnknownEnum.Value_15)
                    {
                        hp = 0;
                    }
                    else if (state == -2 || state > -1)
                    {
                        obj = instance_create(x, y, o09_PlayerHit);
                        obj.damage = 999;
                    }
                }
            }
            
            state = -99;
        }
        else
        {
            state = 0;
        }
        
        speed = 0;
    }
}

enum UnknownEnum
{
    Value_13 = 13,
    Value_15 = 15,
    Value_16
}
