if (state == 0)
{
    if (verify(oPlayer))
    {
        if (direction == 0)
            x = oPlayer.x - 160;
        else
            x = oPlayer.x + 160;
    }
    
    if (t++ >= 40)
    {
        t = 0;
        speed = 2;
        state++;
    }
}

scr08_perspective();
depth = -1;

if (y < -256 || y > (room_height + 256) || x < -256 || x > (room_width + 256))
{
    instance_destroy();
    exit;
}
