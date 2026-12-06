if (other.visible || other.indexNum == 12)
{
    if (o25__Game.dispMapNameCount == 0)
        scrSfx(sfx_collect03, 10);
    
    o25__Game.mapName = other.name;
    o25__Game.mapIndex = other.indexNum;
    o25__Game.dispMapNameCount = 10;
}
