function scr05_IsRotatable(arg0)
{
    if (arg0 == PIECE_STRAWMAN_D)
        return true;
    else if (arg0 == PIECE_STRAWMAN_L)
        return true;
    else if (arg0 == PIECE_STRAWMAN_U)
        return true;
    else if (arg0 == PIECE_STRAWMAN_R)
        return true;
    else if (arg0 == PIECE_SNAKE_H)
        return true;
    else if (arg0 == PIECE_SNAKE_V)
        return true;
    else if (arg0 == PIECE_CANNON_D)
        return true;
    else if (arg0 == PIECE_CANNON_L)
        return true;
    else if (arg0 == PIECE_CANNON_U)
        return true;
    else if (arg0 == PIECE_CANNON_R)
        return true;
    else
        return false;
}
