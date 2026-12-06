function scr19_BattleRefresh()
{
    battleState = 0;
    subMenu = 0;
    menuSel = 0;
    menuSel2 = 0;
    menuSel3 = 0;
    textBoxLines = 1;
    healDeal = -1;
    damageDeal = 0;
    drawEnemies = true;
    lizCurr = 0;
    
    while (!global.g19_alive[lizCurr])
        lizCurr++;
    
    for (var i = 0; i < 3; i++)
    {
        lizRevived[i] = false;
        lizDefender[i] = -1;
        coreDef[i] = lizLevel[i] * 2;
        
        for (var j = 0; j < 2; j++)
        {
            elmDef[i][j] = -1;
            var itemNum = global.g19_invEquip[(i * 2) + j];
            
            if (itemNum != -1)
            {
                if (ds_grid_get(global.g19_dsItem, itemNum, 1) == 2)
                {
                    coreDef[i] += ds_grid_get(global.g19_dsItem, itemNum, 3);
                    elmDef[i][j] = ds_grid_get(global.g19_dsItem, itemNum, 2);
                }
            }
        }
    }
    
    for (var i = 0; i < eCount; i++)
    {
        eDefender[i] = -1;
        eRevived[i] = false;
        
        if (eType[i] == 71)
        {
            eElm[i] = scrChoose(0, 1, 2);
            
            if (eElm[i] == 0)
                eSprite[i] = s19_eJellySlime;
            else if (eElm[i] == 1)
                eSprite[i] = s19_eJellyShell;
            else
                eSprite[i] = s19_eJellyElec;
        }
    }
    
    for (var i = 0; i < eCount; i++)
    {
        if (eAlive[i] && eGuard[i] && scrIRandomRange(0, 2) == 0)
        {
            var defTarget = scrIRandomRange(0, eCount - 1);
            
            while (!eAlive[defTarget])
                defTarget = scrIRandomRange(0, eCount - 1);
            
            eDefender[defTarget] = i;
        }
    }
}
