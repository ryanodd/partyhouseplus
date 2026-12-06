depth = -((y + 12) - camera_get_view_y(view_get_camera(0))) - 500;

if (state == 0)
{
    if (camera_get_view_x(view_get_camera(0)) >= 640)
    {
        with (o31_eGnomeFake)
            state = 20;
    }
}

if (state == 20)
{
    if (t++ >= 15)
    {
        t = 0;
        dir = 270 + (scrIRandomRange(-3, 3) * 15);
        dir = scrWrap(dir, 360);
        var _cardinal = scr31_WeightedDirection(dir);
        
        if (_cardinal == 0)
            image_index = 5;
        else if (_cardinal == 1)
            image_index = 4;
        else if (_cardinal == 2)
            image_index = 5;
        else if (_cardinal == 3)
            image_index = 3;
        
        if (_cardinal == 2)
            face = -1;
        else
            face = 1;
        
        var _spd = scrChoose(0.8, 1.2);
        mSpeed = _spd;
        ysp = -_spd;
        state = 21;
    }
}
else if (state == 21)
{
    var xTest = lengthdir_x(mSpeed, dir);
    var yTest = lengthdir_y(mSpeed, dir);
    x += xTest;
    yy += yTest;
    x = clamp(x, 928, 992);
    yOff += ysp;
    ysp += 0.1;
    y = yy + yOff;
    
    if (yOff >= 0)
    {
        yOff = 0;
        ysp = 0;
        var _cardinal = scr31_WeightedDirection(dir);
        
        if (_cardinal == 0)
            image_index = 2;
        else if (_cardinal == 1)
            image_index = 1;
        else if (_cardinal == 2)
            image_index = 2;
        else if (_cardinal == 3)
            image_index = 0;
        
        if (_cardinal == 2)
            face = -1;
        else
            face = 1;
        
        t = scrChoose(0, 5, 10);
        state = 20;
        
        if (y > 1136)
            instance_destroy();
    }
}
