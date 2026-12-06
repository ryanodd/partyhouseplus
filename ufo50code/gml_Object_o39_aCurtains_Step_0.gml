if (o39__Game.hidCurtains == 1 && o39__Game.currRoom != o39__Game.ROOM_LIVING_ROOM)
{
    o39__Game.hidCurtains = 2;
    instance_destroy();
}
else if (o39__Game.hidCurtains == 2)
{
    instance_destroy();
}
