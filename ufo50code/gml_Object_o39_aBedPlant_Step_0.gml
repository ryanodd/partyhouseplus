if (o39__Game.hidBedPlant == 1 && o39__Game.currRoom != o39__Game.ROOM_BEDROOM)
{
    o39__Game.hidBedPlant = 2;
    instance_destroy();
}
else if (o39__Game.hidBedPlant == 2)
{
    instance_destroy();
}
