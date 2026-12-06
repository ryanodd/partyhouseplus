if (o12__Game.area == 112 && o12__Game.story >= 3)
{
    instance_destroy();
}
else if (o12__Game.area == 34 && o12__Game.storyHornHead > 1)
{
    instance_destroy();
}
else if (o12__Game.area == 5 && o12__Game.storyFort > 0)
{
    instance_destroy();
}
else if (o12__Game.area == 119 && o12__Game.storyThunderbird > 0)
{
    if (o12__Game.storyThunderbird == 1 && !scr12_InvCheckFor("SCALE"))
    {
        chest = instance_create(x, y, o12_mapChest);
        
        with (chest)
        {
            chestID = 117;
            item = "SCALE";
        }
    }
    
    instance_destroy();
}
else if (o12__Game.area == 129 && o12__Game.story >= 16)
{
    instance_create(x, y, o12_mapWarp);
    instance_destroy();
}
else if (o12__Game.area == 132 && x == 992 && y == 2928 && o12__Game.story >= 18)
{
    instance_destroy();
}
else if (o12__Game.area == 133 && x == 784 && y == 2592 && o12__Game.story >= 19)
{
    instance_destroy();
}
else if (o12__Game.area == 134 && x == 544 && y == 2144 && o12__Game.story >= 20)
{
    instance_destroy();
}
else if (o12__Game.area == 135 && x == 752 && y == 1376 && o12__Game.story >= 22)
{
    instance_destroy();
}
else if (o12__Game.area == 143 && x == 1904 && y == 768 && o12__Game.story >= 25)
{
    instance_destroy();
}
