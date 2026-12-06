function scr49_OffBoard(arg0, arg1)
{
    with (o49_Game)
    {
        if (arg0 < LEFT_EDGE || arg1 < TOP_EDGE || arg0 > RIGHT_EDGE || arg1 > BOTTOM_EDGE)
            return true;
        else
            return false;
    }
}
