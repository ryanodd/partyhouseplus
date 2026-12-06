if (state == 10)
{
    if (instance_exists(ufo))
    {
        xd = ufo.x;
        yd = ufo.y - (8 * num);
        ufo.ySpeed += 0.018;
    }
    else
    {
        image_index = 1;
        armed = false;
        x = xd;
        y = yd;
        
        while (place_meeting(x, y, oBlockPar))
            y--;
        
        xx = x;
        yy = y;
        t = 0;
        xsp = scrChoose(-0.7, -0.5, -0.3, 0.3, 0.5, 0.7);
        ysp = -4;
        state = 2;
    }
}
