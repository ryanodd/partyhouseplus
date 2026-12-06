if (!init)
{
    if (place_meeting(x + 16, y, o38_ZapperLine))
        dir = 0;
    else if (place_meeting(x, y - 16, o38_ZapperLine))
        dir = 90;
    else if (place_meeting(x - 16, y, o38_ZapperLine))
        dir = 180;
    else
        dir = 270;
    
    visible = true;
    init = true;
}

if (state == 0)
{
    x += lengthdir_x(4, dir);
    y += lengthdir_y(4, dir);
    var vmod = camera_get_view_y(view_get_camera(0)) % 16;
    
    if (((x - 8) % 16) == 0 && ((y - 8) % 16) == vmod)
    {
        var endd = instance_place(x, y, o38_ZapperCore);
        
        if (endd)
        {
            if ((x - 8) == endd.x && (y - 8) == endd.y)
            {
                instance_destroy();
                exit;
            }
        }
        
        if (!(place_meeting(x + lengthdir_x(16, dir), y + lengthdir_y(16, dir), o38_ZapperLine) || place_meeting(x + lengthdir_x(16, dir), y + lengthdir_y(16, dir), o38_ZapperCore)))
            state++;
    }
}
else if (state == 1)
{
    if (t++ >= 15)
    {
        t = 0;
        
        if (place_meeting(x + lengthdir_x(16, dir - 90), y + lengthdir_y(16, dir - 90), o38_ZapperLine) || place_meeting(x + lengthdir_x(16, dir - 90), y + lengthdir_y(16, dir - 90), o38_ZapperCore))
            dir -= 90;
        else
            dir += 90;
        
        dir = scrWrap(dir, 360);
        state = 0;
    }
}
