with (o06_zPlayer)
{
    if (y < other.y)
        other.depth = o06_PlayerBall.depth - 1;
    else
        other.depth = o06_PlayerBall.depth + 1;
}
