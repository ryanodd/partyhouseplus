function scr12_BattleEndCleanUp(arg0)
{
    state = GAMESTATE_MAP;
    substate = -99;
    sel = 0;
    currPlayer = 0;
    miscCount = 0;
    miscCount2 = 0;
    battleType = 0;
    battleCanRun = true;
    allDead = false;
    
    if (arg0 == 1)
    {
        allDead = true;
        camoCount = 0;
    }
    
    for (var i = 0; i < numPlayers; i++)
    {
        if (!instance_exists(party[i]))
            continue;
        
        party[i].poisoned = battleParty[i].poisoned;
        
        if (party[i].item != "")
        {
            if (inv[party[i].itemSlot] == "")
                inv[party[i].itemSlot] = party[i].item;
            else
                scr12_InvAdd(party[i].item);
            
            party[i].item = "";
        }
        
        party[i].atk = party[i].atkMax;
        party[i].def = party[i].defMax;
        party[i].spd = party[i].spdMax;
        party[i].evd = party[i].evdMax;
        battleParty[i] = -4;
        party[i].turnCount = 0;
        party[i].moved = false;
        
        if (arg0 == 1)
        {
            with (o12_Player)
            {
                if (type > 8)
                    type = origType;
            }
            
            if (allDead)
            {
                rideHorse = HORSE_NOT_RENTED;
            }
            else if (rideHorse == HORSE_RENTED_RIDING)
            {
                rideHorse = HORSE_RENTED;
                rideHorseToggle = false;
            }
        }
        
        party[i].canCheck = true;
    }
    
    for (var i = 0; i < 8; i++)
        enemies[i] = -4;
    
    enemyType = 0;
    currShot = 0;
    maxShots = 1;
    
    for (var i = 0; i < 12; i++)
        shots[i] = 0;
    
    sprite_index = -1;
    
    with (o12_battleChar)
        instance_destroy();
    
    with (o12_battleEnemy)
        instance_destroy();
    
    with (o12_battleEnemyEmpty)
        instance_destroy();
    
    with (o12_mapEnemy)
        instance_destroy();
    
    with (o12_Hand)
        instance_destroy();
    
    with (o12_battleBG)
        instance_destroy();
    
    if (arg0 == 0)
    {
        if (bankBalance > 0)
        {
            var _interest = ceil(bankBalance * 0.02);
            bankYield = min(bankYield + _interest, 999999);
            bankBalance = min(bankBalance + _interest, bankMax);
        }
    }
}
