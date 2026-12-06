if (state == 0)
{
    ysp += 0.075;
    ysp = min(ysp, 4);
    yy += ysp;
    y = floor(yy);
    
    if (t++ >= 15)
    {
        t = 0;
        rot -= 90;
        rot = scrWrap(rot, 360);
        scrFX(s24_FxDust, 1/3, x, y);
    }
    
    if (y > (camera_get_view_y(view_get_camera(0)) + 96))
    {
        if (place_meeting(x, y, oBlockPar))
        {
            while (place_meeting(x, y, oBlockPar))
                y--;
            
            for (var i = 0; i < 2; i++)
            {
                xd[i] = x;
                yd[i] = y;
                dir[i] = (135 - (90 * i)) + scrIRandomRange(-15, 15);
                var s = scrRandomRange(1, 2);
                xspd[i] = lengthdir_x(s, dir[i]);
                yspd[i] = lengthdir_y(s, dir[i]);
            }
            
            x = -9999;
            state++;
        }
    }
}
else if (state == 1)
{
    for (var i = 0; i < 2; i++)
    {
        xd[i] += xspd[i];
        yd[i] += yspd[i];
        yspd[i] += 0.1;
    }
    
    if (t++ >= 30)
        instance_destroy();
}
