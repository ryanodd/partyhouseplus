function scr12_BattleSetupEnemies()
{
    if (battleType == 1)
    {
        scr12_CreateEnemies("BIG ALP", 1, 1, "ALP", 2, 2, "", 0, 0);
    }
    else if (battleType == 2)
    {
        scr12_CreateEnemies("LASHER", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 3)
    {
        scr12_CreateEnemies("D.CAPTAIN", 1, 1, "D.SOLDIER", 5, 5, "", 0, 0);
    }
    else if (battleType == 4)
    {
        scr12_CreateEnemies("BAD BETTY", 1, 1, "OUTLAW", 2, 2, "", 0, 0);
    }
    else if (battleType == 5)
    {
        scr12_CreateEnemies("SHAPESHIFT", 1, 1, "IMPLING", 4, 4, "", 0, 0);
    }
    else if (battleType == 6)
    {
        scr12_CreateEnemies("SCORIA WORM", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 7)
    {
        scr12_CreateEnemies("MESCALITA", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 8)
    {
        scr12_CreateEnemies("PESTILENCE", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 9)
    {
        scr12_CreateEnemies("WAR", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 10)
    {
        scr12_CreateEnemies("FAMINE", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 11)
    {
        scr12_CreateEnemies("DEATH", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 12)
    {
        scr12_CreateEnemies("BIGGAN", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 13)
    {
        scr12_CreateEnemies("GOBBLER", 1, 1, "IMPLING", 4, 4, "", 0, 0);
    }
    else if (battleType == 14)
    {
        scr12_CreateEnemies("HYENA JOE", 1, 1, "R.COYOTE", 6, 6, "", 0, 0);
    }
    else if (battleType == 15)
    {
        scr12_CreateEnemies("XAFAN", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 16)
    {
        scr12_CreateEnemies("IMPLING", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 17)
    {
        scr12_CreateEnemies("OUTLAW", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 18)
    {
        scr12_CreateEnemies("THUNDERBIRD", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 19)
    {
        scr12_CreateEnemies("POSSUM", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 20)
    {
        scr12_CreateEnemies("DARK LORD", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 99)
    {
        scr12_CreateEnemies("TEST", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 100)
    {
        scr12_CreateEnemies("KNOCKER", 1, 2, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 101)
    {
        scr12_CreateEnemies("ALP", 4, 8, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 102)
    {
        scr12_CreateEnemies("WARDEN", 1, 1, "HELLHOUND", 1, 1, "", 0, 0);
    }
    else if (battleType == 103)
    {
        scr12_CreateEnemies("IMPLING", 4, 8, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 104)
    {
        scr12_CreateEnemies("HELLHOUND", 2, 6, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 105)
    {
        scr12_CreateEnemies("DEMONOID", 2, 4, "VAMP BAT", 2, 4, "", 0, 0);
    }
    else if (battleType == 106)
    {
        scr12_CreateEnemies("BARGEST", 2, 2, "DEMONOID", 4, 6, "", 0, 0);
    }
    else if (battleType == 107)
    {
        scr12_CreateEnemies("DEATHSLAB", 1, 4, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 108)
    {
        n = rand(1, 3);
        
        if (n == 1)
            scr12_CreateEnemies("ALLIGATOR", 1, 3, "SKELEPEDE", 0, 3, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("ALLIGATOR", 2, 6, "", 0, 0, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("COTONMOUTH", 1, 4, "SKELEPEDE", 0, 2, "", 0, 0);
    }
    else if (battleType == 109)
    {
        scr12_CreateEnemies("D.ELITE", 2, 6, "WARHOUND", 1, 2, "", 0, 0);
    }
    else if (battleType == 110)
    {
        scr12_CreateEnemies("WRAITH", 4, 8, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 111)
    {
        scr12_CreateEnemies("PALE RIDER", 1, 2, "HANGMAN", 4, 6, "", 0, 0);
    }
    else if (battleType == 112)
    {
        scr12_CreateEnemies("VIOLATOR", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 113)
    {
        scr12_CreateEnemies("DEATHBISON", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (battleType == 114)
    {
        scr12_CreateEnemies("GHOST", 2, 4, "SHADOW", 2, 4, "", 0, 0);
    }
    else if (area == 106)
    {
        n = rand(1, 9);
        
        if (n == 1 || n == 2)
            scr12_CreateEnemies("MOLE RAT", 2, 6, "", 0, 0, "", 0, 0);
        else if (n == 3 || n == 4)
            scr12_CreateEnemies("BAT", 1, 4, "MOLE RAT", 0, 2, "", 0, 0);
        else if (n == 5 || n == 6)
            scr12_CreateEnemies("MOLD", 1, 4, "BAT", 0, 2, "", 0, 0);
        else if (n == 7 || n == 8)
            scr12_CreateEnemies("ALP", 1, 2, "MOLE RAT", 0, 4, "", 0, 0);
        else if (n == 9)
            scr12_CreateEnemies("CENTIPEDE", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (area == 109)
    {
        n = rand(1, 5);
        
        if (n == 1)
            scr12_CreateEnemies("BAT", 4, 8, "", 0, 0, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("ALP", 1, 2, "BAT", 2, 6, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("ALP", 2, 4, "MOLE RAT", 0, 4, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("MOLD", 2, 8, "", 0, 0, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("KNOCKER", 1, 2, "", 0, 0, "", 0, 0);
        else if (n == 6)
            scr12_CreateEnemies("ALP", 1, 2, "BAT", 0, 2, "MOLD", 0, 2);
    }
    else if (area == 111)
    {
        n = rand(1, 7);
        
        if (n == 1)
            scr12_CreateEnemies("IMPLING", 1, 6, "", 0, 0, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("IMPLING", 2, 2, "FORSAKEN", 1, 4, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("TARANTULA", 1, 2, "BOGWAD", 2, 2, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("FORSAKEN", 2, 6, "BOGWAD", 0, 2, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("HELLHOUND", 1, 1, "BANDIT", 0, 2, "", 0, 0);
        else if (n == 6)
            scr12_CreateEnemies("WARDEN", 1, 1, "FORSAKEN", 0, 4, "", 0, 0);
        else if (n == 7)
            scr12_CreateEnemies("BOGWAD", 2, 4, "MOLD", 0, 4, "", 0, 0);
    }
    else if (area == 112)
    {
        n = rand(1, 7);
        
        if (n == 1)
            scr12_CreateEnemies("IMPLING", 1, 8, "", 0, 0, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("IMPLING", 2, 4, "FORSAKEN", 1, 4, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("TARANTULA", 1, 2, "BOGWAD", 2, 4, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("FORSAKEN", 2, 6, "BOGWAD", 0, 2, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("HELLHOUND", 1, 2, "BANDIT", 0, 2, "", 0, 0);
        else if (n == 6)
            scr12_CreateEnemies("WARDEN", 1, 2, "FORSAKEN", 0, 4, "", 0, 0);
        else if (n == 7)
            scr12_CreateEnemies("BOGWAD", 2, 8, "", 0, 0, "", 0, 0);
    }
    else if (area == 113)
    {
        n = rand(1, 6);
        
        if (n == 1)
            scr12_CreateEnemies("R.COYOTE", 2, 4, "COYOTE", 0, 4, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("EAGLE", 1, 4, "HAWK", 0, 4, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("BANDIT", 2, 6, "", 0, 0, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("RATTLER", 1, 4, "", 0, 0, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("SKUNK APE", 1, 2, "", 0, 0, "", 0, 0);
        else if (n == 6)
            scr12_CreateEnemies("STONEFIST", 1, 2, "EAGLE", 0, 2, "", 0, 0);
    }
    else if (area == 115)
    {
        n = rand(1, 6);
        
        if (n == 1)
            scr12_CreateEnemies("CABRA", 2, 6, "", 0, 0, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("VAMP BAT", 2, 4, "BAT", 0, 4, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("PLAGRAT", 2, 4, "MOLE RAT", 0, 4, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("STONEFIST", 1, 2, "RATTLER", 0, 4, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("DEMONOID", 1, 4, "IMPLING", 0, 4, "", 0, 0);
        else if (n == 6)
            scr12_CreateEnemies("CENTIPEDE", 1, 2, "VAMP BAT", 0, 4, "", 0, 0);
    }
    else if (area == 118)
    {
        n = rand(1, 6);
        
        if (n == 1)
            scr12_CreateEnemies("HELLHOUND", 1, 2, "IMPLING", 0, 4, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("HELLHOUND", 1, 2, "TARANTULA", 1, 2, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("VAMP BAT", 4, 4, "BAT", 0, 4, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("TARANTULA", 1, 2, "VAMP BAT", 0, 6, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("IMPLING", 4, 8, "", 0, 0, "", 0, 0);
        else if (n == 6)
            scr12_CreateEnemies("FUNGUS", 2, 4, "MOLD", 0, 4, "", 0, 0);
    }
    else if (area == 119)
    {
        n = rand(1, 5);
        
        if (n == 1)
            scr12_CreateEnemies("EAGLE", 4, 8, "", 0, 0, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("LECHUZA", 2, 6, "EAGLE", 0, 2, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("OUTLAW", 1, 4, "BANDIT", 0, 4, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("COTONMOUTH", 1, 2, "RATTLER", 0, 2, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("DEATHSLAB", 1, 2, "STONEFIST", 0, 2, "", 0, 0);
    }
    else if (area == 120)
    {
        n = rand(1, 13);
        
        if (n == 1 || n == 7)
            scr12_CreateEnemies("FUNGUS", 2, 6, "MOLD", 0, 2, "", 0, 0);
        else if (n == 2 || n == 8)
            scr12_CreateEnemies("SKUNK APE", 2, 4, "FUNGUS", 0, 2, "", 0, 0);
        else if (n == 3 || n == 9)
            scr12_CreateEnemies("DEMONOID", 2, 8, "", 0, 0, "", 0, 0);
        else if (n == 4 || n == 10)
            scr12_CreateEnemies("BARGEST", 1, 2, "DEMONOID", 2, 6, "", 0, 0);
        else if (n == 5 || n == 11)
            scr12_CreateEnemies("GREENTEETH", 1, 2, "GIANT MOTH", 0, 2, "", 0, 0);
        else if (n == 6 || n == 12)
            scr12_CreateEnemies("GIANT MOTH", 1, 4, "FUNGUS", 0, 2, "", 0, 0);
        else if (n == 13)
            scr12_CreateEnemies("SKELEPEDE", 1, 2, "CENTIPEDE", 0, 4, "", 0, 0);
    }
    else if (area == 121)
    {
        n = rand(1, 7);
        
        if (n == 1)
            scr12_CreateEnemies("COTONMOUTH", 1, 4, "RATTLER", 1, 2, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("CLOT", 1, 6, "FUNGUS", 0, 2, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("VAMP BAT", 4, 8, "", 0, 0, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("GREENTEETH", 1, 2, "VAMP BAT", 0, 4, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("ALLIGATOR", 1, 1, "CLOT", 1, 4, "", 0, 0);
        else if (n == 6)
            scr12_CreateEnemies("ALLIGATOR", 1, 4, "", 0, 0, "", 0, 0);
        else if (n == 7)
            scr12_CreateEnemies("SKELEPEDE", 1, 2, "CENTIPEDE", 0, 2, "", 0, 0);
    }
    else if (area == 128)
    {
        n = rand(1, 11);
        
        if (n == 1 || n == 5)
            scr12_CreateEnemies("CROW", 1, 4, "W.ALP", 0, 4, "", 0, 0);
        else if (n == 2 || n == 6)
            scr12_CreateEnemies("SHADOW", 1, 4, "CROW", 0, 4, "", 0, 0);
        else if (n == 3 || n == 7)
            scr12_CreateEnemies("FAMILIAR", 1, 2, "SKINWALKER", 2, 4, "CROW", 0, 2);
        else if (n == 4 || n == 8)
            scr12_CreateEnemies("SKINWALKER", 1, 4, "", 0, 0, "", 0, 0);
        else if (n == 9)
            scr12_CreateEnemies("W.ALP", 1, 4, "SHADOW", 0, 2, "CROW", 0, 2);
        else if (n == 10)
            scr12_CreateEnemies("MOONCAT", 1, 1, "", 0, 0, "", 0, 0);
        else if (n == 11)
            scr12_CreateEnemies("BISONLORD", 1, 1, "", 0, 0, "", 0, 0);
    }
    else if (area == 129)
    {
        n = rand(1, 1);
        
        if (n == 1)
            scr12_CreateEnemies("SKINWALKER", 1, 4, "SHADOW", 0, 4, "", 0, 0);
    }
    else if (area == 132)
    {
        n = rand(1, 9);
        
        if (n == 1 || n == 2)
            scr12_CreateEnemies("PLAGRAT", 4, 8, "", 0, 0, "", 0, 0);
        else if (n == 3 || n == 4)
            scr12_CreateEnemies("BLACK WIND", 1, 2, "FUNGUS", 2, 6, "", 0, 0);
        else if (n == 5 || n == 6)
            scr12_CreateEnemies("BLIGHTED", 2, 6, "PLAGRAT", 0, 2, "", 0, 0);
        else if (n == 7 || n == 8)
            scr12_CreateEnemies("BLIGHTED", 1, 4, "BLACK WIND", 0, 4, "", 0, 0);
        else if (n == 9)
            scr12_CreateEnemies("HORROR", 1, 4, "FUNGUS", 0, 4, "", 0, 0);
    }
    else if (area == 133)
    {
        n = rand(1, 5);
        
        if (n == 1)
            scr12_CreateEnemies("D.ELITE", 1, 6, "WARHOUND", 0, 2, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("HELLCANNON", 2, 6, "", 0, 0, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("WARHOUND", 2, 6, "", 0, 0, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("D.CAVALRY", 1, 2, "D.ELITE", 0, 2, "WARHOUND", 0, 2);
        else if (n == 5)
            scr12_CreateEnemies("INFERNAL", 1, 2, "INCUBUS", 0, 4, "", 0, 0);
    }
    else if (area == 134)
    {
        n = rand(1, 5);
        
        if (n == 1)
            scr12_CreateEnemies("DUSTBALL", 4, 8, "", 0, 0, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("HAWK MOTH", 1, 2, "GIANT MOTH", 0, 4, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("RECLUSE", 1, 4, "DUSTBALL", 0, 4, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("SKELEPEDE", 2, 4, "", 0, 0, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("HELLBIRD", 2, 4, "VAMP BAT", 0, 4, "", 0, 0);
    }
    else if (area == 135)
    {
        n = rand(1, 5);
        
        if (n == 1)
            scr12_CreateEnemies("SHADOW", 4, 8, "", 0, 0, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("LOST SOUL", 2, 4, "SHADOW", 0, 4, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("HANGMAN", 1, 2, "BEHEADED", 1, 4, "LOST SOUL", 0, 2);
        else if (n == 4)
            scr12_CreateEnemies("WRAITH", 1, 4, "SHADOW", 0, 4, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("PALE RIDER", 1, 4, "HANGMAN", 0, 2, "", 0, 0);
    }
    else if (area == 143 || area == 144)
    {
        n = rand(1, 9);
        
        if (n == 1)
            scr12_CreateEnemies("ASSASSIN", 2, 6, "GHOST", 0, 2, "", 0, 0);
        else if (n == 2)
            scr12_CreateEnemies("GHOST", 1, 4, "SHADOW", 0, 4, "", 0, 0);
        else if (n == 3)
            scr12_CreateEnemies("HELLBIRD", 3, 8, "", 0, 0, "", 0, 0);
        else if (n == 4)
            scr12_CreateEnemies("HORROR", 3, 8, "", 0, 0, "", 0, 0);
        else if (n == 5)
            scr12_CreateEnemies("FALLEN", 1, 4, "HORROR", 0, 4, "", 0, 0);
        else if (n == 6)
            scr12_CreateEnemies("WARHOUND", 1, 2, "LOST SOUL", 0, 6, "", 0, 0);
        else if (n == 7)
            scr12_CreateEnemies("MAMBA", 1, 4, "ASSASSIN", 0, 2, "", 0, 0);
        else if (n == 8)
            scr12_CreateEnemies("DARK MONK", 1, 1, "HORROR", 0, 4, "", 0, 0);
        else if (n == 9)
            scr12_CreateEnemies("VIOLATOR", 1, 1, "", 0, 0, "", 0, 0);
    }
    else
    {
        p = party[0];
        
        if (p.x >= 2192 && p.y >= 1872 && p.x < 3040 && p.y < 2480)
        {
            n = rand(1, 5);
            
            if (n == 1)
                scr12_CreateEnemies("MOLE RAT", 1, 4, "", 0, 0, "", 0, 0);
            else if (n == 2)
                scr12_CreateEnemies("TUMBLEWEED", 1, 4, "", 0, 0, "", 0, 0);
            else if (n == 3)
                scr12_CreateEnemies("HAWK", 1, 2, "", 0, 0, "", 0, 0);
            else if (n == 4)
                scr12_CreateEnemies("TUMBLEWEED", 1, 2, "MOLE RAT", 1, 2, "", 0, 0);
            else if (n == 5)
                scr12_CreateEnemies("ROBBER", 1, 2, "", 0, 0, "", 0, 0);
        }
        else if (p.x >= 1952 && p.y >= 2480 && p.x < 2816 && p.y < 3056)
        {
            n = rand(1, 4);
            
            if (n == 1)
                scr12_CreateEnemies("MOLE RAT", 2, 6, "", 0, 0, "", 0, 0);
            else if (n == 2)
                scr12_CreateEnemies("TUMBLEWEED", 2, 4, "MOLE RAT", 1, 4, "", 0, 0);
            else if (n == 3)
                scr12_CreateEnemies("HAWK", 1, 2, "TUMBLEWEED", 1, 4, "", 0, 0);
            else if (n == 4)
                scr12_CreateEnemies("ROBBER", 1, 2, "TUMBLEWEED", 1, 4, "", 0, 0);
        }
        else if ((p.x >= 1440 && p.y >= 1872 && p.x < 1616 && p.y < 2048) || (p.x >= 1616 && p.y >= 1872 && p.x < 2192 && p.y < 2480))
        {
            n = rand(1, 5);
            
            if (n == 1)
                scr12_CreateEnemies("MOLE RAT", 4, 8, "", 0, 0, "", 0, 0);
            else if (n == 2)
                scr12_CreateEnemies("TUMBLEWEED", 2, 4, "MOLE RAT", 2, 4, "", 0, 0);
            else if (n == 3)
                scr12_CreateEnemies("HAWK", 2, 6, "TUMBLEWEED", 0, 2, "", 0, 0);
            else if (n == 4)
                scr12_CreateEnemies("ROBBER", 2, 4, "HAWK", 0, 4, "", 0, 0);
            else if (n == 5)
                scr12_CreateEnemies("ALP", 1, 4, "MOLE RAT", 0, 4, "", 0, 0);
        }
        else if ((p.x >= 2640 && p.y >= 1584 && p.x < 3776 && p.y < 1872) || (p.x >= 3040 && p.y >= 1872 && p.x < 3792 && p.y < 2304))
        {
            n = rand(1, 7);
            
            if (n == 1)
                scr12_CreateEnemies("COYOTE", 1, 6, "", 0, 0, "", 0, 0);
            else if (n == 2)
                scr12_CreateEnemies("R.COYOTE", 1, 2, "COYOTE", 0, 4, "", 0, 0);
            else if (n == 3)
                scr12_CreateEnemies("BANDIT", 1, 4, "", 0, 0, "", 0, 0);
            else if (n == 4)
                scr12_CreateEnemies("BANDIT", 1, 2, "ROBBER", 0, 4, "", 0, 0);
            else if (n == 5)
                scr12_CreateEnemies("HAWK", 1, 2, "COYOTE", 2, 4, "", 0, 0);
            else if (n == 6)
                scr12_CreateEnemies("HAWK", 4, 8, "", 0, 0, "", 0, 0);
            else if (n == 7)
                scr12_CreateEnemies("RATTLER", 1, 1, "HAWK", 0, 2, "", 0, 0);
        }
        else if ((p.x >= 2640 && p.y >= 976 && p.x < 3776 && p.y < 1584) || (p.x >= 3152 && p.y >= 752 && p.x < 3664 && p.y < 976))
        {
            n = rand(1, 7);
            
            if (n == 1)
                scr12_CreateEnemies("COYOTE", 4, 8, "", 0, 0, "", 0, 0);
            else if (n == 2)
                scr12_CreateEnemies("R.COYOTE", 2, 4, "COYOTE", 0, 2, "HAWK", 0, 2);
            else if (n == 3)
                scr12_CreateEnemies("BANDIT", 3, 6, "", 0, 0, "", 0, 0);
            else if (n == 4)
                scr12_CreateEnemies("BANDIT", 2, 4, "ROBBER", 2, 4, "", 0, 0);
            else if (n == 5)
                scr12_CreateEnemies("BOGWAD", 1, 4, "HAWK", 0, 4, "", 0, 0);
            else if (n == 6)
                scr12_CreateEnemies("TARANTULA", 1, 2, "BOGWAD", 0, 6, "", 0, 0);
            else if (n == 7)
                scr12_CreateEnemies("RATTLER", 1, 2, "", 0, 0, "", 0, 0);
        }
        else if (p.x >= 2304 && p.y >= 1632 && p.x < 2448 && p.y < 1872)
        {
            n = rand(1, 5);
            
            if (n == 1)
                scr12_CreateEnemies("SKUNK APE", 1, 6, "", 0, 0, "", 0, 0);
            else if (n == 2)
                scr12_CreateEnemies("SKUNK APE", 1, 6, "", 0, 0, "", 0, 0);
            else if (n == 3)
                scr12_CreateEnemies("SKUNK APE", 1, 6, "", 0, 0, "", 0, 0);
            else if (n == 4)
                scr12_CreateEnemies("SKUNK APE", 1, 6, "", 0, 0, "", 0, 0);
            else if (n == 5)
                scr12_CreateEnemies("BISONMAN", 1, 1, "", 0, 0, "", 0, 0);
        }
        else if ((p.x >= 1440 && p.y >= 976 && p.x < 2640 && p.y < 1872) || (p.x >= 1312 && p.y >= 1120 && p.x < 1440 && p.y < 1312))
        {
            n = rand(1, 13);
            
            if (n == 1 || n == 2)
                scr12_CreateEnemies("EAGLE", 1, 2, "JACKALOP", 0, 6, "", 0, 0);
            else if (n == 3 || n == 4)
                scr12_CreateEnemies("EAGLE", 2, 6, "DUST DEVIL", 0, 2, "", 0, 0);
            else if (n == 5 || n == 6)
                scr12_CreateEnemies("SKUNK APE", 1, 2, "DUST DEVIL", 0, 4, "", 0, 0);
            else if (n == 7 || n == 8)
                scr12_CreateEnemies("CABRA", 1, 4, "JACKALOP", 0, 2, "", 0, 0);
            else if (n == 9 || n == 10)
                scr12_CreateEnemies("SKUNK APE", 1, 2, "CABRA", 0, 2, "", 0, 0);
            else if (n == 11 || n == 12)
                scr12_CreateEnemies("DARK RIDER", 1, 4, "DUST DEVIL", 0, 2, "", 0, 0);
            else if (n == 13)
                scr12_CreateEnemies("BISONMAN", 1, 1, "", 0, 0, "", 0, 0);
        }
        else if ((p.x >= 48 && p.y >= 1312 && p.x < 1440 && p.y < 1952) || (p.x >= 1088 && p.y >= 1120 && p.x < 1312 && p.y < 1312))
        {
            n = rand(1, 13);
            
            if (n == 1 || n == 7)
                scr12_CreateEnemies("JACKALOP", 4, 8, "", 0, 0, "", 0, 0);
            else if (n == 2 || n == 8)
                scr12_CreateEnemies("JACKALOP", 2, 4, "DUST DEVIL", 2, 4, "", 0, 0);
            else if (n == 3 || n == 9)
                scr12_CreateEnemies("DUST DEVIL", 4, 8, "", 0, 0, "", 0, 0);
            else if (n == 4 || n == 10)
                scr12_CreateEnemies("CABRA", 2, 4, "JACKALOP", 0, 2, "", 0, 0);
            else if (n == 5 || n == 11)
                scr12_CreateEnemies("SKUNK APE", 1, 2, "CABRA", 0, 4, "", 0, 0);
            else if (n == 6 || n == 12)
                scr12_CreateEnemies("DARK RIDER", 2, 4, "IMPLING", 0, 2, "", 0, 0);
            else if (n == 13)
                scr12_CreateEnemies("JUMP BEAN", 1, 1, "", 0, 0, "", 0, 0);
        }
        else if (p.x >= 1440 && p.y >= 512 && p.x < 3152 && p.y < 976)
        {
            n = rand(1, 5);
            
            if (n == 1)
                scr12_CreateEnemies("TORNADO", 1, 4, "DUST DEVIL", 1, 4, "", 0, 0);
            else if (n == 2)
                scr12_CreateEnemies("HANGMAN", 1, 4, "OUTLAW", 0, 4, "", 0, 0);
            else if (n == 3)
                scr12_CreateEnemies("PALE RIDER", 1, 2, "DARK RIDER", 0, 4, "", 0, 0);
            else if (n == 4)
                scr12_CreateEnemies("DEATHSLAB", 1, 4, "TORNADO", 0, 4, "", 0, 0);
            else if (n == 5)
                scr12_CreateEnemies("HELLCANNON", 1, 1, "", 0, 0, "", 0, 0);
        }
        else if (p.x >= 1088 && p.y >= 512 && p.x < 1440 && p.y < 1120)
        {
            n = rand(1, 5);
            
            if (n == 1)
                scr12_CreateEnemies("TORNADO", 4, 8, "", 0, 0, "", 0, 0);
            else if (n == 2)
                scr12_CreateEnemies("GUNSLINGER", 1, 4, "OUTLAW", 0, 4, "", 0, 0);
            else if (n == 3)
                scr12_CreateEnemies("PALE RIDER", 1, 2, "HANGMAN", 0, 4, "", 0, 0);
            else if (n == 4)
                scr12_CreateEnemies("DEATHSLAB", 2, 4, "", 0, 0, "", 0, 0);
            else if (n == 5)
                scr12_CreateEnemies("HELLCANNON", 1, 2, "GUNSLINGER", 0, 2, "", 0, 0);
        }
        else if (p.x >= 1088 && p.y >= 64 && p.x < 1952 && p.y < 512)
        {
            n = rand(1, 5);
            
            if (n == 1)
                scr12_CreateEnemies("INCUBUS", 1, 3, "DEMONOID", 0, 5, "", 0, 0);
            else if (n == 2)
                scr12_CreateEnemies("GUNSLINGER", 2, 4, "OUTLAW", 0, 2, "HANGMAN", 0, 2);
            else if (n == 3)
                scr12_CreateEnemies("PALE RIDER", 2, 4, "", 0, 0, "", 0, 0);
            else if (n == 4)
                scr12_CreateEnemies("HELLCANNON", 1, 4, "", 0, 0, "", 0, 0);
            else if (n == 5)
                scr12_CreateEnemies("BEHANDLER", 1, 2, "", 0, 0, "", 0, 0);
        }
        else if (p.x >= 640 && p.y >= 1952 && p.x < 1168 && p.y < 2176)
        {
            n = rand(1, 15);
            
            if (n == 1 || n == 2)
                scr12_CreateEnemies("BARGEST", 1, 2, "INCUBUS", 2, 4, "", 0, 0);
            else if (n == 3 || n == 4)
                scr12_CreateEnemies("FALLEN", 1, 2, "INCUBUS", 0, 6, "", 0, 0);
            else if (n == 5 || n == 6)
                scr12_CreateEnemies("HELLBIRD", 2, 8, "", 0, 0, "", 0, 0);
            else if (n == 7 || n == 8)
                scr12_CreateEnemies("HORROR", 1, 4, "", 0, 0, "", 0, 0);
            else if (n == 9 || n == 10)
                scr12_CreateEnemies("HORROR", 1, 1, "INCUBUS", 2, 5, "DEMONOID", 0, 2);
            else if (n == 11 || n == 12)
                scr12_CreateEnemies("FALLEN", 1, 2, "HELLBIRD", 0, 2, "", 0, 0);
            else if (n == 13 || n == 14)
                scr12_CreateEnemies("INFERNAL", 1, 2, "", 0, 0, "", 0, 0);
            else if (n == 15)
                scr12_CreateEnemies("VILENTCUBE", 1, 1, "", 0, 0, "", 0, 0);
        }
        else
        {
            n = rand(1, 7);
            
            if (n == 1)
                scr12_CreateEnemies("BARGEST", 1, 2, "INCUBUS", 2, 4, "", 0, 0);
            else if (n == 2)
                scr12_CreateEnemies("FALLEN", 1, 2, "INCUBUS", 0, 6, "", 0, 0);
            else if (n == 3)
                scr12_CreateEnemies("HELLBIRD", 2, 8, "", 0, 0, "", 0, 0);
            else if (n == 4)
                scr12_CreateEnemies("HORROR", 1, 4, "", 0, 0, "", 0, 0);
            else if (n == 5)
                scr12_CreateEnemies("HORROR", 1, 1, "INCUBUS", 2, 5, "DEMONOID", 0, 2);
            else if (n == 6)
                scr12_CreateEnemies("FALLEN", 1, 2, "HELLBIRD", 0, 2, "", 0, 0);
            else if (n == 7)
                scr12_CreateEnemies("INFERNAL", 1, 2, "", 0, 0, "", 0, 0);
        }
    }
}
