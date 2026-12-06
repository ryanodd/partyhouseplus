if (o18__Game.state == 200)
{
}
else if (completed == 0 && level > 0 && level <= 50)
{
    if (o18__Game.mapComplete[level - 1] == 1)
        completed = 1;
}
