if (abs(xsp2) > 0.1)
{
    xsp2 *= 0.97;
    xx += xsp2;
}

if (state < 10)
{
    sineA += 5;
    
    if (sineA >= 360)
        sineA -= 360;
    
    ySin += (dsin(sineA) * 0.3);
    sineB += 3;
    
    if (sineB >= 360)
        sineB -= 360;
    
    xSin += (dsin(sineB) * 0.5);
}

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (xx < ((oPlayer.x - 48 - 6) + xSin))
            xsp += acc;
        else if (xx > ((oPlayer.x - 48) + 6 + xSin))
            xsp -= acc;
        else if (abs(xsp) > 0.02)
            xsp *= 0.95;
        else
            xsp = 0;
        
        if ((y - ySin) < (oPlayer.y - 6))
        {
            ysp += acc;
            yMov = 1;
        }
        else if ((y - ySin) > (oPlayer.y + 6))
        {
            ysp -= acc;
            yMov = -1;
        }
        else
        {
            yMov = 0;
            
            if (abs(ysp) > 0.02)
                ysp *= 0.95;
            else
                ysp = 0;
        }
    }
    
    if (step < 5)
    {
        if (camera_get_view_x(view_get_camera(0)) > xTrig[step])
            state++;
    }
}
else if (state == 1)
{
    if (xx < (((xPos[step] + 8) - 6) + xSin))
        xsp += acc;
    else if (xx > (xPos[step] + 8 + 6 + xSin))
        xsp -= acc;
    else if (abs(xsp) > 0.02)
        xsp *= 0.95;
    else
        xsp = 0;
    
    if ((y - ySin) < ((yPos[step] + 8) - 6))
    {
        ysp += acc;
        yMov = 1;
    }
    else if ((y - ySin) > (yPos[step] + 8 + 6))
    {
        ysp -= acc;
        yMov = -1;
    }
    else
    {
        yMov = 0;
        
        if (abs(ysp) > 0.02)
            ysp *= 0.95;
        else
            ysp = 0;
    }
    
    if (t++ >= 300)
    {
        t = 0;
        step++;
        
        if (x < (camera_get_view_x(view_get_camera(0)) - 8))
        {
            x = camera_get_view_x(view_get_camera(0)) + 8;
            xx = x;
            xsp2 = 3;
        }
        
        state = 0;
    }
}
else if (state == 10)
{
    shipTilt = 20;
    xsp = lengthdir_x(1, dir);
    ysp = lengthdir_y(1, dir);
    
    if (dir < 45)
        rot = 0;
    else if (dir < 135)
        rot = 90;
    else if (dir < 225)
        rot = 180;
    else
        rot = 270;
    
    dir += 3;
    
    if (dir >= 360)
    {
        dir = 0;
        rot = 0;
        xsp = 1;
        ysp = 0;
        state = 0;
    }
}

if (state < 10)
{
    if (tLoop++ >= 90)
    {
        tLoop = 0;
        
        if (x > (camera_get_view_x(view_get_camera(0)) + 32) && scrIRandomRange(0, 9) == 0)
            state = 10;
    }
}

if (yMov == -1)
{
    if (shipTilt < 20)
        shipTilt += 5;
    else if (shipTilt < 40)
        shipTilt++;
}
else if (yMov == 1)
{
    if (shipTilt > 20)
        shipTilt -= 5;
    else if (shipTilt > 0)
        shipTilt--;
}
else if (shipTilt < 20)
{
    shipTilt++;
}
else if (shipTilt > 20)
{
    shipTilt--;
}

image_index = round(shipTilt / 10);
xsp = clamp(xsp, -1, 1);
ysp = clamp(ysp, -1, 1);
xx += xsp;
yy += ysp;
x = ceil(xx);
y = ceil(yy + ySin);
