if (state == 0)
{
    if (t++ >= 60)
    {
        t = 0;
        scrSfx(sfx_drop01, 50, false, false);
        
        if (instance_exists(oPlayer))
        {
            if (x > oPlayer.x)
                xDir = -1;
            else
                xDir = 1;
        }
        else
        {
            xDir = scrChoose(-1, 1);
        }
        
        yP = y;
        sine = 90;
        yDif = 0;
        ySpeed = 0;
        state++;
    }
}
else if (state == 1)
{
    if (!place_meeting(x + xDir, y, oBlockPar))
        x += (xDir * 0.5);
    
    if (x < (camera_get_view_x(view_get_camera(0)) + 64))
        x = camera_get_view_x(view_get_camera(0)) + 64;
    else if (x > (camera_get_view_x(view_get_camera(0)) + 320))
        x = camera_get_view_x(view_get_camera(0)) + 320;
    
    if (sine < 270)
        sine += 2;
    else
        sine = 270;
    
    ySpeed = 3 * sin(degtorad(sine));
    
    if (!place_meeting(x, y + ySpeed, oBlockPar))
        y += ySpeed;
    
    if (y <= yP)
    {
        y = yP;
        state = 0;
    }
}
