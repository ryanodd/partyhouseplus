if (!instance_exists(o09__Game))
    exit;

if (state == 0)
{
    if (o09__Game.survivalMode && !instance_exists(o09_MapSurvival))
    {
        if (o09__Game.wave > 32)
        {
            numMonstersToGen = 8;
            
            if (o09__Game.wave > 38)
                numBigMonstersMax = 8;
            else if (o09__Game.wave > 32)
                numBigMonstersMax = 7;
            else
                numBigMonstersMax = 6;
        }
        else if (o09__Game.wave > 6)
        {
            numMonstersToGen = 7;
            
            if (o09__Game.wave > 28)
                numBigMonstersMax = 6;
            else if (o09__Game.wave > 22)
                numBigMonstersMax = 5;
            else if (o09__Game.wave > 16)
                numBigMonstersMax = 4;
            else if (o09__Game.wave > 14)
                numBigMonstersMax = 3;
            else if (o09__Game.wave > 12)
                numBigMonstersMax = 2;
            else
                numBigMonstersMax = 1;
        }
        else if (o09__Game.wave > 2)
        {
            numMonstersToGen = 6;
            numBigMonstersMax = 0;
        }
        else
        {
            numMonstersToGen = 5;
            numBigMonstersMax = 0;
        }
        
        numMonsters = numMonstersToGen;
        numBigMonsters = 0;
        event_user(11);
        killCount = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (time > 0)
        time -= 1;
    
    if (killCount >= numMonsters)
    {
        miscCount = 60;
        state = 2;
    }
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
    }
    else
    {
        with (o09__Game)
        {
            scrSfx(soundSurvivalWave, 70);
            
            if (wave < 99)
                wave++;
            
            if (wave == 10)
                scrWin(global.GARDEN_WIN);
        }
        
        time = timeMax;
        killCount = 0;
        state = 3;
        miscCount = 210;
    }
}
else if (state == 3)
{
    if ((o09__Game.wave % 3) == 0)
    {
        npc1 = false;
        npc2 = false;
        npc3 = false;
        
        for (i = 0; i < 3; i++)
        {
            n = rand(1, 3);
            
            if (n == 1)
            {
                if (npc1)
                {
                    n = rand(2, 3);
                    
                    if (n == 2 && npc2)
                        n = 3;
                    else if (n == 3 && npc3)
                        n = 2;
                }
                else
                {
                    npc1 = true;
                    obj = instance_create(3856, 344, o09_npcScared);
                }
            }
            
            if (n == 2)
            {
                if (npc2)
                {
                    n = 3;
                    
                    if (npc3)
                    {
                        n = 1;
                        obj = instance_create(3856, 344, o09_npcScared);
                        npc1 = true;
                    }
                }
                else
                {
                    npc2 = true;
                    obj = instance_create(3888, 376, o09_npcScared);
                }
            }
            
            if (n == 3)
            {
                if (npc3)
                {
                    if (npc1)
                    {
                        obj = instance_create(3888, 376, o09_npcScared);
                        npc2 = true;
                    }
                    else
                    {
                        obj = instance_create(3856, 344, o09_npcScared);
                        npc1 = true;
                    }
                }
                else
                {
                    npc3 = true;
                    obj = instance_create(3872, 408, o09_npcScared);
                }
            }
            
            obj.countsAsKill = false;
            
            if (i == 0)
            {
                obj.walkSpeed = 2;
                obj.item = 0;
            }
            else if (i == 1)
            {
                obj.walkSpeed = 3;
                obj.item = 1;
            }
            else
            {
                obj.walkSpeed = 4;
                obj.item = 2;
            }
        }
    }
    
    state = 4;
}
else if (state == 4)
{
    if (miscCount > 0)
        miscCount -= 1;
    else
        state = 0;
}
