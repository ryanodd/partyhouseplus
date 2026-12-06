function scr25_ClearMap()
{
    with (o25__Food)
        instance_destroy();
    
    with (o25__RockBreak)
        instance_destroy();
    
    with (o25_Ant)
    {
        nullDeath = true;
        instance_destroy();
    }
    
    with (o25_AntCorpse)
        instance_destroy();
    
    with (o25_AntChewed)
        instance_destroy();
    
    with (o25_FightCloud)
        instance_destroy();
    
    with (o25__AntQueen)
        instance_destroy();
    
    with (o25__AntBQTrapped)
        instance_destroy();
    
    with (o25__Spider)
    {
        gardenGoal = false;
        instance_destroy();
    }
    
    with (o25_Poison)
        instance_destroy();
}
