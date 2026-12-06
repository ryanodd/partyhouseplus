function scr28_Checkpoints()
{
    if (inGoal)
        exit;
    
    var ccheckpoint = instance_place(x, y, o28_CheckpointH);
    
    if (verify(ccheckpoint))
    {
        var cnum = ccheckpoint.num;
        
        if (cnum == 0)
        {
            if ((currCheck[0] + currCheck[1] + currCheck[2]) == 3)
            {
                lap++;
                
                if (num == 0)
                {
                    with (o28_Mas)
                    {
                        totalP1Laps++;
                        var lapTime = current_time - lapP1TimeStamp;
                        totalP1Time += lapTime;
                        lapP1TimeStamp = current_time;
                    }
                }
                else if (num == 1)
                {
                    with (o28_Mas)
                    {
                        totalP2Laps++;
                        var lapTime = current_time - lapP2TimeStamp;
                        totalP2Time += lapTime;
                        lapP2TimeStamp = current_time;
                    }
                }
                
                if (life < 3)
                {
                    life++;
                    heal = 90;
                }
                
                if (human)
                {
                    scrSfx(sfx_select03, 45);
                    
                    with (o28_TV)
                    {
                        lap = other.lap;
                        
                        if (lap < 8)
                            t = 60;
                        else
                            t = 120;
                    }
                }
            }
            
            currCheck[0] = 1;
            currCheck[1] = 0;
            currCheck[2] = 0;
        }
        else if (cnum == 1)
        {
            if (currCheck[0] == 1)
                currCheck[1] = 1;
        }
        else if (cnum == 2)
        {
            if (currCheck[1] == 1)
                currCheck[2] = 1;
            else if (currCheck[0] == 1)
                currCheck[0] = 0;
        }
        
        if (lap == 8)
        {
            inGoal = true;
            goalSign = 60;
            
            with (o28_Mas)
            {
                if (!trigEndPhaseBGM)
                {
                    scrBGM(bgm28_stress);
                    trigEndPhaseBGM = true;
                }
            }
            
            if (verify(dad))
            {
                lapPos = (5 - dad.goalPos) * 1000000;
                dad.goalPos++;
                
                if (human)
                {
                    if (num == 0)
                        dad.p1InGoal = true;
                    else
                        dad.p2InGoal = true;
                    
                    with (dad)
                    {
                        if ((!multip && p1InGoal) || (multip && p1InGoal && p2InGoal))
                            scrBGM(bgm28_results);
                    }
                }
                
                human = false;
                
                if (num == 0)
                {
                    with (o28_Mas)
                    {
                        totalP1Races++;
                        var raceTime = current_time - raceP1TimeStamp;
                        totalP1RaceTime += raceTime;
                        raceP1TimeStamp = current_time;
                    }
                }
                else if (num == 1)
                {
                    with (o28_Mas)
                    {
                        totalP2Races++;
                        var raceTime = current_time - raceP2TimeStamp;
                        totalP2RaceTime += raceTime;
                        raceP2TimeStamp = current_time;
                    }
                }
            }
        }
    }
}
