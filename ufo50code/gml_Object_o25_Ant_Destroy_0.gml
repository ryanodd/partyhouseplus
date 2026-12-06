if (!nullDeath)
{
    instance_create(x, y, o25_AntCorpse);
    
    if (carryFood)
        instance_create(x, y, o25__Food);
    
    if (!isCPU)
    {
        if (type == 0)
        {
            with (o25_AntBlackQueen)
            {
                if (o25__Game.respawnCount[0] == 0)
                {
                    alarm[1] = birthTimePlayer;
                    o25__Game.respawnCount[0] = birthTimePlayer;
                }
            }
        }
        else if (type == 1)
        {
            with (o25_AntRedQueen)
            {
                if (o25__Game.respawnCount[1] == 0)
                {
                    alarm[1] = birthTimePlayer;
                    o25__Game.respawnCount[1] = birthTimePlayer;
                }
            }
        }
    }
}
