function scr28_RankUpdate()
{
    for (i = 0; i < (rCount + 1); i++)
    {
        with (racer[i])
        {
            if (!inGoal)
            {
                if (currCheck[2] == 1)
                    checkpDist = point_distance(x, y, other.checkp[0].xc, other.checkp[0].yc);
                else if (currCheck[1] == 1)
                    checkpDist = point_distance(x, y, other.checkp[2].xc, other.checkp[2].yc);
                else if (currCheck[0] == 1)
                    checkpDist = point_distance(x, y, other.checkp[1].xc, other.checkp[1].yc);
                else
                    checkpDist = point_distance(x, y, other.checkp[0].xc, other.checkp[0].yc);
                
                lapPos = ((lap * 10000) + (currCheck[0] * 1000) + (currCheck[1] * 1000) + (currCheck[2] * 1000)) - checkpDist;
            }
        }
        
        if (instance_exists(racer[i]))
        {
            ds_grid_set(dsRank, 0, i, racer[i]);
            ds_grid_set(dsRank, 1, i, racer[i].lapPos);
        }
    }
    
    ds_grid_sort(dsRank, 1, 0);
}
