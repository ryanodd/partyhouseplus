if (state == 0)
{
    var p = scr34_playerfind(x, y);
    
    if (p != -1)
    {
        if (abs((x + 8) - p.x) < 80)
        {
            if ((x + 8) < ((camera_get_view_x(view_get_camera(0)) + 384) - 32))
                state++;
        }
    }
}
else if (state == 1)
{
    if (global.halfTime == 0)
    {
        y++;
        image_index++;
    }
    
    var cliff = instance_place(x, y + 1, oCliff);
    
    if (cliff)
    {
        scrSfx(sfx_elec02, 55);
        var orb1 = instance_create(x, y + 8, o34_eOrbB);
        orb1.xSpeed = -4;
        var orb2 = instance_create(x + 8, y + 8, o34_eOrbB);
        orb2.xSpeed = 4;
        instance_destroy();
    }
}
