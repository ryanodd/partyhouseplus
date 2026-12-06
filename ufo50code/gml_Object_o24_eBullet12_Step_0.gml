ysp += 0.1;
ysp = min(ysp, 4);
yy += ysp;
y = floor(yy);

if (place_meeting(x, y, oBlockPar))
{
    with (o24_Mas)
        scrSfx(soundFireHazard, 52);
    
    instance_create(x, y, o24_FireHaz);
    instance_destroy();
    exit;
}

if (y > (camera_get_view_y(view_get_camera(0)) + 216))
{
    instance_destroy();
    exit;
}
