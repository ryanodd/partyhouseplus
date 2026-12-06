depth = -((y + 32) - camera_get_view_y(view_get_camera(0)));
sine = scrWrap(sine + 3, 360);
ysp = dsin(sine) * 0.2;
yOff += ysp;

if (spd != 0)
{
    xx += lengthdir_x(spd, dir);
    yy += lengthdir_y(spd, dir);
}

x = round(xx);
y = floor(yy + yOff);

if (high)
{
    var _aboveBridge = place_meeting(x, y + 16, o31_Bridge);
    
    if (_aboveBridge)
        shadow = true;
    else
        shadow = false;
}
