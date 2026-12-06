var _yview = camera_get_view_y(view_get_camera(0));
depth = -((y + 12) - _yview);

if (tStun > 0)
{
    tStun--;
    exit;
}

if (state == 0)
{
    if (t++ >= 15)
    {
        t = scrChoose(-6, 0, 6);
        
        if (!track)
        {
            dir = point_direction(x + 8, y, xAim, _yview + 224);
        }
        else
        {
            var p = scr31_pFind(x + xCenter, y + yCenter, 1);
            
            if (p != -1)
                dir = point_direction(x + xCenter, y + yCenter, p.x, p.y);
        }
        
        dir = round((dir + scrIRandomRange(-20, 20)) / 10) * 10;
        
        if (scrIRandomRange(0, 3) == 0 && !runIn)
        {
            mSpeed = 0.5;
            ySpeed = -1;
        }
        else
        {
            mSpeed = 0.8;
            ySpeed = -1.5;
        }
        
        if (track)
            mSpeed *= 1.25;
        
        image_index = 1;
        runIn = false;
        state = 1;
    }
}
else if (state == 1)
{
    var xTest = lengthdir_x(mSpeed, dir);
    var yTest = lengthdir_y(mSpeed, dir);
    
    if (!instance_place(x + xTest, y - yOff, oBlockPar))
        x += xTest;
    
    if (!instance_place(x, (y - yOff) + yTest, oBlockPar))
        yy += yTest;
    
    yOff += ySpeed;
    ySpeed += 0.1;
    y = yy + yOff;
    
    if (yOff >= 0)
    {
        image_index = 0;
        yOff = 0;
        ySpeed = 0;
        
        if (y > (_yview + 216))
        {
            instance_destroy();
            exit;
        }
        
        if (position_meeting(x + 8, y + 16, o31_Pit))
        {
            instance_destroy();
            exit;
        }
        
        state = 0;
    }
}
