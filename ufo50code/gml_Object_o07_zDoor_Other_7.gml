if (state == 1)
{
    state = 2;
}
else if (state == 3)
{
    if (!o07__Game.bossActive)
    {
        sprite_index = s07_Door;
    }
    else
    {
        sprite_index = s07_DoorClose_Lock;
        image_index = 0;
    }
    
    state = 0;
}
