if (o39__Game.hidLoungePlant == 1 && o39__Game.currRoom != o39__Game.ROOM_LOUNGE)
{
    o39__Game.hidLoungePlant = 2;
    instance_destroy();
}
else if (o39__Game.hidLoungePlant == 2)
{
    instance_destroy();
}
