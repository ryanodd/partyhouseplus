for (i = 0; i < 10; i++)
{
    tx = arenaX + (rand(0, arenaWidth - 2) * 16);
    ty = arenaY + (rand(0, arenaHeight - 2) * 16);
    
    if (!position_meeting(tx + 8, ty + 8, o27__Active) && !position_meeting(tx + 8, ty + 8, o27_Player))
    {
        instance_create(tx, ty, o27__Follower);
        break;
    }
}
