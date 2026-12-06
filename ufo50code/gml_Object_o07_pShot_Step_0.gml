if (verify(o07__Game))
{
    if (x < o07__Game.areaX || x > (o07__Game.areaX + o07__Game.areaWidth) || y < o07__Game.areaY || y > (o07__Game.areaY + o07__Game.areaHeight))
        instance_destroy();
}
