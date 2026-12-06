if (state == STATE_RACING && qSpeed > o14_Game.SPEED_LOWER)
    qSpeed--;

if (poison && x > (camera_get_view_x(view_get_camera(0)) + 192))
{
    alarm[0] = round(alarm[0] * 0.5) + 1;
    
    if ((x + speed) > (camera_get_view_x(view_get_camera(0)) + 250))
        alarm[0] = 1;
}

alarm[1] = 50;
