function scr14_SimulateRace()
{
    var TARGET_POS = 305;
    
    for (var i = 0; i < 3; i++)
    {
        pos[i] = 0;
        tripTimer[i] = scr14_SetTripTimer(currQ[i].clumsy, false);
        fallTimer[i] = 0;
        fatigueTimer[i] = 50;
        simSpeed[i] = currQ[i].qSpeed;
    }
    
    repeat (200)
    {
        for (var i = 0; i < 3; i++)
        {
            tripTimer[i]--;
            
            if (tripTimer[i] == 0)
                tripTimer[i] = scr14_SetTripTimer(currQ[i].clumsy, false);
        }
    }
    
    var r = 0;
    
    do
    {
        for (var i = 0; i < 3; i++)
        {
            if (fallTimer[i])
                fallTimer[i]--;
            
            if (tripTimer[i])
                tripTimer[i]--;
            
            if (fatigueTimer[i])
                fatigueTimer[i]--;
            
            if (fallTimer[i] == 0 || fallTimer[i] > 95)
            {
                var spd = simSpeed[i] / 100;
                
                if (spd < 0.1)
                    spd = 0.1;
                
                pos[i] += spd;
            }
            
            if (tripTimer[i] == 0)
            {
                fallTimer[i] = 140;
                tripTimer[i] = scr14_SetTripTimer(currQ[i].clumsy, false);
            }
            
            if (fatigueTimer[i] == 0)
            {
                if (simSpeed[i] > SPEED_LOWER)
                    simSpeed[i]--;
                
                fatigueTimer[i] = 50;
            }
            
            if (pos[i] >= TARGET_POS)
            {
                if (r == 0)
                {
                    finalPos[0] = pos[0];
                    finalPos[1] = pos[1];
                    finalPos[2] = pos[2];
                }
                
                rank[r] = i;
                pos[i] = -99999999;
                simSpeed[i] = 0;
                r++;
            }
        }
    }
    until (r == 3);
    
    return rank[0];
}
