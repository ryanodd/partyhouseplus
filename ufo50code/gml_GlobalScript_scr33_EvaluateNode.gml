function scr33_EvaluateNode(arg0)
{
    var node = arg0;
    var nX = node.x + NODE_X_CENTER;
    var nY = node.y + NODE_Y_CENTER;
    var util = -1;
    
    if (node.player == opponent)
        enemyNode = true;
    else
        enemyNode = false;
    
    if (node.player != player)
    {
        util++;
        
        if (enemyNode && (armyValue[player] >= armyValue[opponent] || ds_list_size(unitPool[player]) >= POOL_SIZE))
        {
            if (ds_list_size(unitPool[player]) > 0)
            {
                canAttack = true;
                util++;
            }
        }
        
        if (enemyNode && armyValue[player] < armyValue[opponent] && ds_list_size(unitPool[player]) < POOL_SIZE && !castleExtraTheatened)
        {
            if (ds_list_size(unitPool[player]) > 0)
                canAttack = true;
            
            util -= 2;
        }
        
        if (enemyNode && castleExtraTheatened)
        {
            if (ds_list_size(unitPool[player]) > 0)
            {
                canAttack = true;
                util += 2;
            }
        }
        
        if (enemyNode && ds_list_empty(unitPool[player]))
        {
            canAttack = false;
            util -= 10;
        }
        
        var g = instance_position(nX, nY, o33_MapGold);
        
        if (instance_exists(g))
        {
            if (!g.destroy)
            {
                util++;
                
                if (gold[player] < UC_AVERAGE_COST)
                    util += 0.5;
            }
        }
        
        var s = instance_position(nX, nY, o33_Scroll);
        
        if (instance_exists(s))
        {
            if (!s.destroy)
                util++;
        }
        
        var mine = instance_position(nX, nY, o33_GoldMine);
        
        if (instance_exists(mine) && !enemyNode)
        {
            if (mine.player != player && !mine.destroy)
            {
                if (mine.player == 0 && lvlExtraGold)
                    util++;
                
                if (mine.player == 0)
                    util++;
                
                if (mine.player == opponent && mine.v1 >= (mine.MINE_AMOUNT / 2))
                    util += 2;
                
                if (upgrades[player][UP_MINING])
                    util += 0.5;
            }
        }
        
        var tavern = instance_position(nX, nY, o33_Tavern);
        
        if (instance_exists(tavern) && !enemyNode)
        {
            var bargainingBonus = UC_AVERAGE_COST * upgrades[player][UP_BARGAINING];
            
            if (unitList[tavern.v1].cost <= (gold[player] + bargainingBonus) || unitList[tavern.v2].cost <= (gold[player] + bargainingBonus) || unitList[tavern.v3].cost <= (gold[player] + bargainingBonus))
            {
                if (ds_list_size(reservePool[player]) < RESERVE_SIZE && !tavern.destroy)
                {
                    util += (0.5 * floor(gold[player] / UC_AVERAGE_COST));
                    
                    if (upgrades[player][UP_BARGAINING])
                        util += 0.5;
                    
                    if (ds_list_size(unitPool[player]) <= 3)
                        util += 2;
                }
            }
        }
        
        var dNodeToCastle = point_distance(nX - 16, nY - 16, castleX[opponent], castleY[opponent]);
        var percentChange = (dCastle - dNodeToCastle) / dCastle;
        
        if (percentChange > 0)
        {
            if (armyValue[player] >= armyValue[opponent] || ds_list_size(unitPool[player]) >= POOL_SIZE)
                util += (percentChange / 3);
            else
                util -= (percentChange / 3);
        }
        
        if (util < 0)
            util = 0;
    }
    
    return util;
}
