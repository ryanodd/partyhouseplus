function scr13_AlertOfficers(arg0, arg1, arg2, arg3)
{
    var sourceID = arg0;
    var soundX = arg1;
    var soundY = arg2;
    var sourceTeam = 0;
    
    if (verify(sourceID))
    {
        if (sourceID.type == OBJ_CHARACTER)
            sourceTeam = sourceID.team;
        else
            sourceTeam = sourceID.objTeam;
    }
    
    with (o13_Officer)
    {
        if (point_distance(x, y - 8, soundX, soundY) <= arg3)
        {
            if (sourceID != id)
            {
                if (sourceTeam == team)
                {
                    if (mode != CHASE)
                    {
                        if (sourceID.type == OBJ_CHARACTER && chaseTargetX != -1)
                            scr13_BecomeAlert(true, sourceID.chaseTargetX, sourceID.chaseTargetY);
                        else
                            scr13_BecomeAlert(true, soundX, soundY);
                    }
                }
                else if (!sawPlayer)
                {
                    scr13_BecomeAlert(true, soundX, soundY);
                }
                else
                {
                    scr13_BecomeAlert(false, soundX, soundY);
                }
            }
        }
    }
}
