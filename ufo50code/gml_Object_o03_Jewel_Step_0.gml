if (state == 0)
{
    if (t++ >= 30)
    {
        speed = mSpeed;
        state = 1;
    }
}
else if (state == 1)
{
    var xd = lengthdir_x(speed, direction);
    var yd = lengthdir_y(speed, direction);
    
    if (place_meeting(x + xd, y + yd, oBlockPar))
    {
        with (o03_Mas)
            scrSfx(soundJewelBounce, 20);
        
        var flip = 0;
        
        if (place_meeting(x + xd, y, oBlockPar))
            flip += 1;
        
        if (place_meeting(x, y + yd, oBlockPar))
            flip += 2;
        
        if (flip == 1)
        {
            hspeed *= -1;
        }
        else if (flip == 2)
        {
            vspeed *= -1;
        }
        else if (flip == 3)
        {
            hspeed *= -1;
            vspeed *= -1;
        }
    }
}

if (tImg-- <= 0)
{
    if (image_index == 0)
    {
        tImg = scrIRandomRange(10, 60);
        image_index = 1;
    }
    else
    {
        tImg = 2;
        image_index = 0;
    }
}
