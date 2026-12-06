function scr05_OnBoard(arg0, arg1)
{
    if (arg0 >= 0 && arg0 < BOARD_WIDTH && arg1 >= 0 && arg1 < BOARD_HEIGHT)
        return true;
    else
        return false;
}
