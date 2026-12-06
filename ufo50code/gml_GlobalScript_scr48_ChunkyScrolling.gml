function scr48_ChunkyScrolling()
{
    var _scrollDir = argument[0];
    var _margin = 32;
    var _xview;
    
    if (argument_count > 1)
        _xview = argument[1];
    else
        _xview = camera_get_view_x(view_get_camera(0));
    
    if (!(x > (_xview - _margin)))
        return false;
    
    if (!(x < (_xview + 384 + _margin)))
        return false;
    
    var quantX = scrQuantize((bboxRight() + bbox_left) / 2, 8);
    
    if (o48_Game.scrollDir == 0 && bboxRight() < (o48_Game.finalScrollX + o48_Game.BORDER_LEFT) && quantX < (_xview + o48_Game.BORDER_LEFT + (1 * o48_Game.TILE_DIM)))
    {
        visible = false;
        return false;
    }
    
    if (o48_Game.scrollDir == 180 && bbox_left > ((o48_Game.finalScrollX + 384) - o48_Game.BORDER_RIGHT) && quantX > ((_xview + 384) - o48_Game.BORDER_RIGHT - (1 * o48_Game.TILE_DIM)))
    {
        visible = false;
        return false;
    }
    
    var _yview;
    
    if (argument_count > 2)
        _yview = argument[2];
    else
        _yview = camera_get_view_y(view_get_camera(0));
    
    if (!(y > (_yview - _margin)))
        return false;
    
    if (!(y < (_yview + 216 + _margin)))
        return false;
    
    var quantY = scrQuantize((bboxBottom() + bbox_top) / 2, 8);
    
    if (o48_Game.scrollDir == 90 && bbox_top > ((o48_Game.finalScrollY + 216) - o48_Game.BORDER_BOTTOM) && quantY > ((_yview + 216) - o48_Game.BORDER_BOTTOM - (1 * o48_Game.TILE_DIM)))
    {
        visible = false;
        return false;
    }
    
    if (o48_Game.scrollDir == 270 && (bboxBottom() + (0.5 * o48_Game.TILE_DIM)) < (o48_Game.finalScrollY + o48_Game.BORDER_TOP) && quantY < (_yview + o48_Game.BORDER_TOP + (0.5 * o48_Game.TILE_DIM)))
    {
        visible = false;
        return false;
    }
    
    visible = true;
}
