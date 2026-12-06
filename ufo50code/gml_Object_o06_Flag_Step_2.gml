with (o06_zPlayer)
{
    if (y < other.y)
        other.depth = o06_PlayerBall.depth - 1;
    else
        other.depth = o06_PlayerBall.depth + 1;
}

if (instance_exists(o06__Game))
    active = x == o06__Game.flagX && y == o06__Game.flagY;

if (active)
{
    activeTime = approach(activeTime, 8, 0.2);
    image_index = floor(1 + (activeTime % 4));
}
else
{
    activeTime = 0;
    image_index = 0;
}
