function scr05_GetGridY(arg0)
{
    if (!instance_exists(arg0))
        return -1;
    
    return floor((arg0.y - BOARD_OFF_Y) / SQUARE_HEIGHT);
}
