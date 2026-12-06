function scr05_GetGridX(arg0)
{
    if (!instance_exists(arg0))
        return -1;
    
    return floor((arg0.x - BOARD_OFF_X) / SQUARE_WIDTH);
}
