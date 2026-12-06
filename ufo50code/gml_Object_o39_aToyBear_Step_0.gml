if (o39__Game.hidToyBear == 1 && o39__Game.currRoom != o39__Game.ROOM_PLAYROOM)
{
    o39__Game.hidToyBear = 2;
    instance_destroy();
}
else if (o39__Game.hidToyBear == 2)
{
    instance_destroy();
}
