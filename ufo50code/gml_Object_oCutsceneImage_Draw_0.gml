var _cam = view_get_camera(0);
var _viewX = camera_get_view_x(_cam);
var _viewY = camera_get_view_y(_cam);

if (appearDelay > 0)
{
    appearDelay--;
    exit;
}
else if (flickerIn > 0)
{
    flickerIn--;
    
    if ((flickerIn % 2) == 0)
        exit;
}

if (myDelay == 0 && myTimeTotal > 0)
{
    x = _viewX + xstart + lerp(posXFrom, posXTo, myTime / myTimeTotal);
    y = _viewY + ystart + lerp(posYFrom, posYTo, myTime / myTimeTotal);
    myTime = approach(myTime, myTimeTotal, 1);
    
    if (((myTimeTotal - myTime) < flickerOut && (myTime % 2) == 0) || (flickerOut > 1 && myTime == myTimeTotal))
        exit;
}
else
{
    x = _viewX + xstart + posXFrom;
    y = _viewY + ystart + posYFrom;
    myDelay = max(myDelay - 1, 0);
}

if (myGridLock > 0)
{
    x = round(x / myGridLock) * myGridLock;
    y = round(y / myGridLock) * myGridLock;
}

draw_self();
