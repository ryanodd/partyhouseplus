sprite_index = s45_engle_HawkEscape;

if (!instance_exists(o45_eFinalTank) && y > (o45__Game.areaY - 16))
{
    timer++;
    x += 1;
    y -= 1;
    image_index = (timer div 10) % 2;
}
else if (!instance_exists(o45_eFinalTank))
{
    y = o45__Game.areaY - 16;
    timer = 0;
}
else if (o45_eFinalTank.x <= ((camera_get_view_x(view_get_camera(0)) + 384) - 96) || timer > 0)
{
    if (timer < 80)
    {
        image_index = 2;
        timer++;
        x = o45_eFinalTank.x + 20;
        y = approach(y, o45_eFinalTank.y - 64, 4);
        
        if (y == (o45_eFinalTank.y - 64))
            image_index = 3;
    }
    else
    {
        timer++;
        depth = o45_eFinalTank.depth + 10;
        image_index = 4;
        x = o45_eFinalTank.x + 20;
        
        if (timer > 120)
            y = approach(y, o45_eFinalTank.y - 32, 1);
        
        if (y == (o45_eFinalTank.y - 32))
            instance_destroy();
    }
}
