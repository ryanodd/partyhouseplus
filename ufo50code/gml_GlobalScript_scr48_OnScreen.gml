function scr48_OnScreen(arg0, arg1, arg2, arg3)
{
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    if (x >= (_xview + o48_Game.BORDER_LEFT + arg0) && x < ((_xview + 384) - o48_Game.BORDER_RIGHT - arg2) && y >= (_yview + o48_Game.BORDER_TOP + arg1) && y < ((_yview + 216) - o48_Game.BORDER_BOTTOM - arg3))
        return true;
    else
        return false;
}
