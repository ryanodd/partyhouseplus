mushMade = 0;

if (global.attractMode)
{
    instance_create(128, 64, o27_eMushAppear);
}
else if (state != -99)
{
    for (i = 0; i < 20; i++)
    {
        tx = arenaX + (rand(0, arenaWidth - 2) * 16);
        ty = arenaY + (rand(0, arenaHeight - 2) * 16);
        
        if (!position_meeting(tx + 8, ty + 8, o27__Active))
        {
            instance_create(tx, ty, o27_eMushAppear);
            mushMade += 1;
            
            if (rank == 0 && mushMade == 1)
                break;
            else if (rank == 1 && mushMade == 2)
                break;
            else if (rank == 2 && mushMade == 3)
                break;
            else if (rank == 3 && mushMade == 4)
                break;
        }
    }
}

instance_create(0, 0, o27_FloorGen);
