if (!verify(oPlayer))
    exit;

xv = camera_get_view_x(view_get_camera(0));
yv = camera_get_view_y(view_get_camera(0));
xVeil = scrQuantize(oPlayer.x - 200, 16);
yVeil = scrQuantize(oPlayer.y - 4 - 120, 16);
yVeil = clamp(yVeil, 0, yCamMax);
xOff = oPlayer.x - (xv + 192);
