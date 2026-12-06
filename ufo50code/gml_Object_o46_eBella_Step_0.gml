event_inherited();

if (state < 0)
    exit;

if (state == 0)
{
    if (x < ((camera_get_view_x(view_get_camera(0)) + 384) - 16))
    {
        if (round(speed * 0.95) > 0)
        {
            speed *= 0.95;
        }
        else
        {
            speed = 0;
            xx = x;
            state++;
        }
    }
}
else if (state == 1)
{
    if (!global.halfTime)
        xx++;
    
    if (tPos < 120)
    {
        tPos++;
    }
    else
    {
        tPos = 0;
        xPosD = scrIRandomRange(-1, 1) * 16;
        yPosD = scrIRandomRange(-2, 2) * 16;
    }
    
    if (abs(xPos - xPosD) > 0.2)
        xPos += ((xPosD - xPos) * 0.05);
    else
        xPos = xPosD;
    
    if (abs(yPos - yPosD) > 0.2)
        yPos += ((yPosD - yPos) * 0.05);
    else
        yPos = yPosD;
    
    x = xx + xPos;
}

sine += 3;

if (sine > 360)
    sine -= 360;

ySine += (dsin(sine) * 0.8);
y = yy + yPos + ySine + yEscape;

if (tAtt < 90)
{
    if (!photoed && yEscape == 0)
        tAtt++;
}
else if (stepAtt < 8)
{
    if (scrOnScreenEx(0))
    {
        stepAtt++;
        
        if (scrIRandomRange(0, 3) != 0)
        {
            if (!shotSound)
            {
                if (verify(o46_Mas))
                    scrSfx(o46_Mas.soundBellaShot, 45);
                
                shotSound = true;
            }
            
            var bullet = instance_create(x - 24, y, o46_eBullet1);
            bullet.speed = 2;
            var pp = scr46_RandomPlayer();
            
            if (verify(pp))
                bullet.direction = round(point_direction(x, y, pp.x, pp.y) / 10) * 10;
            else
                bullet.direction = 180;
            
            bullet.direction = min(220, max(140, bullet.direction));
            bullet.direction += ds_list_find_value(dsBul, stepAtt - 1);
            bullet.direction += scrChoose(-5, 0, 5);
            bullet.sprite_index = s46_eBullet5;
            bullet.image_index = 3;
        }
    }
}
else
{
    scrShuffle(dsBul);
    shotSound = false;
    tAtt = 0;
    stepAtt = 0;
}

if (x > 3200)
{
    if (yEscape == 0)
    {
        yEscape = -0.1;
    }
    else
    {
        yEscape *= 1.05;
        
        if (yEscape < -256)
            instance_destroy();
    }
}
