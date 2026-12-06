function scr12_BattleEndOfTurnCleanUp()
{
    for (i = 0; i < numPlayers; i++)
    {
        if (party[i] != -4)
        {
            battleParty[i].useItem = false;
            battleParty[i].useSkill = false;
            battleParty[i].defend = false;
            battleParty[i].run = false;
            party[i].moved = false;
            party[i].turnCount = 0;
            party[i].item = "";
        }
    }
    
    for (i = 0; i < 8; i++)
    {
        if (enemies[i] != -4)
        {
            enemies[i].moved = false;
            enemies[i].turnCount = 0;
        }
    }
    
    for (i = 0; i < numPlayers; i++)
    {
        if (battleParty[i].blind)
        {
            if (battleParty[i].blindCount == 0)
            {
                battleParty[i].blindCount = 1;
            }
            else
            {
                n = rand(0, 50);
                
                if (n <= party[i].res)
                    battleParty[i].blind = false;
            }
        }
        
        if (battleParty[i].stunned)
        {
            if (battleParty[i].stunCount == 0)
            {
                battleParty[i].stunCount = 1;
            }
            else
            {
                n = rand(0, 50 - (battleParty[i].stunCount * 10));
                
                if (n <= party[i].res)
                {
                    battleParty[i].stunned = false;
                    battleParty[i].stunCount = 0;
                }
                else
                {
                    battleParty[i].stunCount += 1;
                }
            }
        }
        
        if (battleParty[i].confused)
        {
            if (battleParty[i].confusedCount == 0)
            {
                battleParty[i].confusedCount = 1;
            }
            else
            {
                n = rand(0, 50 - (battleParty[i].confusedCount * 10));
                
                if (n <= party[i].res)
                {
                    battleParty[i].confused = false;
                    battleParty[i].confusedCount = 0;
                }
                else
                {
                    battleParty[i].confusedCount += 1;
                }
            }
        }
    }
    
    for (i = 0; i < numPlayers; i++)
    {
        if (battleParty[i].poisoned)
        {
            miscCount = 90;
            d = rand(1, ceil(party[i].hp / 10));
            party[i].hp = scrSafeSub(party[i].hp, d);
            tx = viewx + 64;
            ty = viewy + 8 + (40 * i);
            obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_BattleFXPow);
            obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_battleDamage);
            obj.val = d;
        }
    }
}
