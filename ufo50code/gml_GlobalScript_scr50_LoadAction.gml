function scr50_LoadAction(arg0, arg1, arg2, arg3)
{
    var play = arg0;
    var gd = arg1;
    var act = arg2;
    var lev = arg3;
    var prog = godPrograms[play][gd];
    var action = prog.actions[act];
    
    with (action)
    {
        type = -1;
        
        for (var i = 0; i < NUM_STEPS; i++)
        {
            for (var j = 0; j < NUM_PARAMS; j++)
                action.params[i][j] = -1;
        }
        
        level = lev;
    }
    
    var step = 0;
    var actionID = GOD_ACTIONS[gd][act];
    action.actionID = actionID;
    
    if (actionID == 0)
    {
        if (lev == 0)
        {
            action.type = PRODUCE;
            action.params[step][0] = 10;
            action.params[step][1] = SEEDS;
            step++;
            action.params[step][0] = 3;
            action.params[step][1] = SEEDS;
            action.params[step][2] = TREE;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = PRODUCE;
            action.params[step][0] = 10;
            action.params[step][1] = SEEDS;
            step++;
            action.type = PRODUCE;
            action.params[step][0] = 3;
            action.params[step][1] = SEEDS;
            action.params[step][2] = TREE;
            step++;
            action.params[step][0] = 1;
            action.params[step][1] = WORKERS;
            action.params[step][2] = BATH;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = PRODUCE;
            action.params[step][0] = 18;
            action.params[step][1] = SEEDS;
            step++;
            action.type = PRODUCE;
            action.params[step][0] = 3;
            action.params[step][1] = SEEDS;
            action.params[step][2] = TREE;
            step++;
            action.params[step][0] = 1;
            action.params[step][1] = WORKERS;
            action.params[step][2] = BATH;
            step++;
        }
    }
    
    if (actionID == 1)
    {
        if (lev == 0)
        {
            action.type = RECRUIT;
            action.params[step][0] = SOLDIERS;
            action.params[step][1] = 4;
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = lerp(ARCHERS, KNIGHTS, SWAP_ARCHERS_KNIGHTS);
            action.params[step][1] = lerp(6, 8, SWAP_ARCHERS_KNIGHTS);
            action.params[step][2] = SEEDS;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = RECRUIT;
            action.params[step][0] = SOLDIERS;
            action.params[step][1] = 3;
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = lerp(ARCHERS, KNIGHTS, SWAP_ARCHERS_KNIGHTS);
            action.params[step][1] = lerp(4, 5, SWAP_ARCHERS_KNIGHTS);
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = SOLDIERS;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = RECRUIT;
            action.params[step][0] = SOLDIERS;
            action.params[step][1] = 2;
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = lerp(ARCHERS, KNIGHTS, SWAP_ARCHERS_KNIGHTS);
            action.params[step][1] = lerp(3, 4, SWAP_ARCHERS_KNIGHTS);
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = KNIGHTS;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
        }
    }
    
    if (actionID == 2)
    {
        if (lev == 0)
        {
            action.type = MOVE;
            action.params[step][MOVE_DIAGONAL] = 0;
            action.params[step][MOVE_ATTACK] = 0;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = MOVE;
            action.params[step][MOVE_DIAGONAL] = 1;
            action.params[step][MOVE_ATTACK] = 0;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = MOVE;
            action.params[step][MOVE_DIAGONAL] = 1;
            action.params[step][MOVE_ATTACK] = 1;
            step++;
        }
    }
    
    if (actionID == 3)
    {
        if (lev == 0)
        {
            action.type = MOVE;
            action.params[step][MOVE_ATTACK] = 0;
            action.params[step][MOVE_MOUNTAIN] = 0;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = MOVE;
            action.params[step][MOVE_ATTACK] = 1;
            action.params[step][MOVE_MOUNTAIN] = 0;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = MOVE;
            action.params[step][MOVE_ATTACK] = 1;
            action.params[step][MOVE_MOUNTAIN] = 1;
            step++;
        }
    }
    
    if (actionID == 4)
    {
        if (lev == 0)
        {
            action.type = BUILD;
            action.params[step][0] = TREE;
            action.params[step][1] = 2;
            action.params[step][2] = WORKERS;
            step++;
            action.type = BUILD;
            action.params[step][0] = NEST;
            action.params[step][1] = 3;
            action.params[step][2] = WORKERS;
            step++;
            action.params[step][0] = HOUSE;
            action.params[step][1] = 3;
            action.params[step][2] = WORKERS;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = BUILD;
            action.params[step][0] = TREE;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
            action.type = BUILD;
            action.params[step][0] = NEST;
            action.params[step][1] = 2;
            action.params[step][2] = WORKERS;
            step++;
            action.type = BUILD;
            action.params[step][0] = HOUSE;
            action.params[step][1] = 2;
            action.params[step][2] = WORKERS;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = BUILD;
            action.params[step][0] = TREE;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
            action.type = BUILD;
            action.params[step][0] = NEST;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
            action.type = BUILD;
            action.params[step][0] = HOUSE;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
        }
    }
    
    if (actionID == 5)
    {
        if (lev == 0)
        {
            action.type = RECRUIT;
            action.params[step][0] = lerp(KNIGHTS, ARCHERS, SWAP_ARCHERS_KNIGHTS);
            action.params[step][1] = lerp(8, 6, SWAP_ARCHERS_KNIGHTS);
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = BOMBERS;
            action.params[step][1] = 10;
            action.params[step][2] = SEEDS;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = RECRUIT;
            action.params[step][0] = lerp(KNIGHTS, ARCHERS, SWAP_ARCHERS_KNIGHTS);
            action.params[step][1] = lerp(5, 4, SWAP_ARCHERS_KNIGHTS);
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = BOMBERS;
            action.params[step][1] = 7;
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = PRIESTS;
            action.params[step][1] = 2;
            action.params[step][2] = FOSSILS;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = RECRUIT;
            action.params[step][0] = lerp(KNIGHTS, ARCHERS, SWAP_ARCHERS_KNIGHTS);
            action.params[step][1] = lerp(4, 3, SWAP_ARCHERS_KNIGHTS);
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = BOMBERS;
            action.params[step][1] = 5;
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = PRIESTS;
            action.params[step][1] = 1;
            action.params[step][2] = FOSSILS;
            step++;
        }
    }
    
    if (actionID == 6)
    {
        if (lev == 0)
        {
            action.type = PRODUCE;
            action.params[step][0] = 4;
            action.params[step][1] = SEEDS;
            action.params[step][2] = TREE;
            step++;
            action.params[step][0] = 1;
            action.params[step][1] = FOSSILS;
            action.params[step][2] = HOUSE;
            step++;
            action.params[step][0] = 1;
            action.params[step][1] = WORKERS;
            action.params[step][2] = BATH;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = PRODUCE;
            action.params[step][0] = 5;
            action.params[step][1] = SEEDS;
            action.params[step][2] = TREE;
            step++;
            action.params[step][0] = 1;
            action.params[step][1] = FOSSILS;
            action.params[step][2] = HOUSE;
            step++;
            action.params[step][0] = 2;
            action.params[step][1] = WORKERS;
            action.params[step][2] = BATH;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = PRODUCE;
            action.params[step][0] = 6;
            action.params[step][1] = SEEDS;
            action.params[step][2] = TREE;
            step++;
            action.params[step][0] = 2;
            action.params[step][1] = FOSSILS;
            action.params[step][2] = HOUSE;
            step++;
            action.params[step][0] = 2;
            action.params[step][1] = WORKERS;
            action.params[step][2] = BATH;
            step++;
        }
    }
    
    if (actionID == 7)
    {
        if (lev == 0)
        {
            action.params[step][0] = BATH;
            action.params[step][1] = 4;
            action.params[step][2] = SEEDS;
            step++;
            action.type = BUILD;
            action.params[step][0] = TREE;
            action.params[step][1] = 2;
            action.params[step][2] = WORKERS;
            step++;
            action.params[step][0] = HOUSE;
            action.params[step][1] = 3;
            action.params[step][2] = WORKERS;
            step++;
        }
        
        if (lev == 1)
        {
            action.params[step][0] = BATH;
            action.params[step][1] = 3;
            action.params[step][2] = SEEDS;
            step++;
            action.type = BUILD;
            action.params[step][0] = TREE;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
            action.params[step][0] = HOUSE;
            action.params[step][1] = 2;
            action.params[step][2] = WORKERS;
            step++;
        }
        
        if (lev == 2)
        {
            action.params[step][0] = BATH;
            action.params[step][1] = 2;
            action.params[step][2] = SEEDS;
            step++;
            action.type = BUILD;
            action.params[step][0] = TREE;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
            action.params[step][0] = HOUSE;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
        }
    }
    
    if (actionID == 8)
    {
        if (lev == 0)
        {
            action.type = MIRACLE;
            
            if (fogOfWar)
            {
                action.params[step][0] = OFFERING;
                action.params[step][1] = 3;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = EARTH_MOVE;
                action.params[step][1] = 3;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = FREEZE;
                action.params[step][1] = 6;
                action.params[step][2] = FOSSILS;
                step++;
            }
            else
            {
                action.params[step][0] = OFFERING;
                action.params[step][1] = 3;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = EARTH_MOVE;
                action.params[step][1] = 3;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = FREEZE;
                action.params[step][1] = 7;
                action.params[step][2] = FOSSILS;
                step++;
            }
        }
        
        if (lev == 1)
        {
            if (fogOfWar)
            {
                action.type = MIRACLE;
                action.params[step][0] = OFFERING;
                action.params[step][1] = 2;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = EARTH_MOVE;
                action.params[step][1] = 2;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = FREEZE;
                action.params[step][1] = 3;
                action.params[step][2] = FOSSILS;
                step++;
            }
            else
            {
                action.type = MIRACLE;
                action.params[step][0] = OFFERING;
                action.params[step][1] = 2;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = EARTH_MOVE;
                action.params[step][1] = 2;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = FREEZE;
                action.params[step][1] = 5;
                action.params[step][2] = FOSSILS;
                step++;
            }
        }
        
        if (lev == 2)
        {
            if (fogOfWar)
            {
                action.type = MIRACLE;
                action.params[step][0] = OFFERING;
                action.params[step][1] = 1;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = EARTH_MOVE;
                action.params[step][1] = 1;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = FREEZE;
                action.params[step][1] = 2;
                action.params[step][2] = FOSSILS;
                step++;
            }
            else
            {
                action.type = MIRACLE;
                action.params[step][0] = OFFERING;
                action.params[step][1] = 1;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = EARTH_MOVE;
                action.params[step][1] = 1;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = FREEZE;
                action.params[step][1] = 3;
                action.params[step][2] = FOSSILS;
                step++;
            }
        }
    }
    
    if (actionID == 9)
    {
        if (lev == 0)
        {
            action.type = MUSTER;
            action.params[step][0] = 2;
            action.params[step][1] = SOLDIERS;
            action.params[step][2] = NEST;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = MUSTER;
            action.params[step][0] = 1;
            action.params[step][1] = KNIGHTS;
            action.params[step][2] = NEST;
            step++;
            action.params[step][0] = 1;
            action.params[step][1] = PRIESTS;
            action.params[step][2] = HOUSE;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = MUSTER;
            action.params[step][0] = 1;
            action.params[step][1] = KNIGHTS;
            action.params[step][2] = NEST;
            step++;
            action.params[step][0] = 1;
            action.params[step][1] = PRIESTS;
            action.params[step][2] = HOUSE;
            step++;
            action.params[step][0] = 1;
            action.params[step][1] = BOMBERS;
            action.params[step][2] = BATH;
            step++;
        }
    }
    
    if (actionID == 10)
    {
        if (lev == 0)
        {
            action.type = MOVE;
            action.params[step][MOVE_MOUNTAIN] = 0;
            action.params[step][MOVE_DIAGONAL] = 0;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = MOVE;
            action.params[step][MOVE_MOUNTAIN] = 1;
            action.params[step][MOVE_DIAGONAL] = 0;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = MOVE;
            action.params[step][MOVE_MOUNTAIN] = 1;
            action.params[step][MOVE_DIAGONAL] = 1;
            step++;
        }
    }
    
    if (actionID == 11)
    {
        if (lev == 0)
        {
            action.type = TRADE;
            action.params[step][0] = true;
            action.params[step][1] = 1;
            action.params[step][2] = FOSSILS;
            action.params[step][3] = 4;
            action.params[step][4] = SEEDS;
            step++;
            action.params[step][0] = true;
            action.params[step][1] = 4;
            action.params[step][2] = SEEDS;
            action.params[step][3] = 1;
            action.params[step][4] = WORKERS;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = TRADE;
            action.params[step][0] = true;
            action.params[step][1] = 1;
            action.params[step][2] = FOSSILS;
            action.params[step][3] = 6;
            action.params[step][4] = SEEDS;
            step++;
            action.params[step][0] = true;
            action.params[step][1] = 3;
            action.params[step][2] = SEEDS;
            action.params[step][3] = 1;
            action.params[step][4] = WORKERS;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = TRADE;
            action.params[step][0] = true;
            action.params[step][1] = 1;
            action.params[step][2] = FOSSILS;
            action.params[step][3] = 9;
            action.params[step][4] = SEEDS;
            step++;
            action.params[step][0] = true;
            action.params[step][1] = 2;
            action.params[step][2] = SEEDS;
            action.params[step][3] = 1;
            action.params[step][4] = WORKERS;
            step++;
        }
    }
    
    if (actionID == 12)
    {
        if (lev == 0)
        {
            action.type = PRODUCE;
            action.params[step][0] = 3;
            action.params[step][1] = FOSSILS;
            step++;
            action.params[step][0] = 2;
            action.params[step][1] = FOSSILS;
            action.params[step][2] = HOUSE;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = PRODUCE;
            action.params[step][0] = 8;
            action.params[step][1] = SEEDS;
            step++;
            action.type = PRODUCE;
            action.params[step][0] = 3;
            action.params[step][1] = FOSSILS;
            step++;
            action.params[step][0] = 2;
            action.params[step][1] = FOSSILS;
            action.params[step][2] = HOUSE;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = PRODUCE;
            action.params[step][0] = 16;
            action.params[step][1] = SEEDS;
            step++;
            action.type = PRODUCE;
            action.params[step][0] = 3;
            action.params[step][1] = FOSSILS;
            step++;
            action.params[step][0] = 2;
            action.params[step][1] = FOSSILS;
            action.params[step][2] = HOUSE;
            step++;
        }
    }
    
    if (actionID == 13)
    {
        if (lev == 0)
        {
            action.type = RECRUIT;
            action.params[step][0] = PRIESTS;
            action.params[step][1] = 8;
            action.params[step][2] = SEEDS;
            step++;
        }
        
        if (lev == 1)
        {
            action.type = RECRUIT;
            action.params[step][0] = PRIESTS;
            action.params[step][1] = 5;
            action.params[step][2] = SEEDS;
            step++;
            action.params[step][0] = BOMBERS;
            action.params[step][1] = 8;
            action.params[step][2] = SEEDS;
            step++;
            action.type = RECRUIT;
            action.params[step][0] = ARCHERS;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
        }
        
        if (lev == 2)
        {
            action.type = RECRUIT;
            action.params[step][0] = PRIESTS;
            action.params[step][1] = 4;
            action.params[step][2] = SEEDS;
            step++;
            action.type = RECRUIT;
            action.params[step][0] = BOMBERS;
            action.params[step][1] = 6;
            action.params[step][2] = SEEDS;
            step++;
            action.type = RECRUIT;
            action.params[step][0] = PRIESTS;
            action.params[step][1] = 1;
            action.params[step][2] = WORKERS;
            step++;
        }
    }
    
    if (actionID == 14)
    {
        if (lev == 0)
        {
            action.type = MIRACLE;
            
            if (fogOfWar)
            {
                action.params[step][0] = REVEAL;
                action.params[step][1] = 3;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = TELEPORT;
                action.params[step][1] = 6;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = LIGHTNING;
                action.params[step][1] = 9;
                action.params[step][2] = FOSSILS;
                step++;
            }
            else
            {
                action.params[step][0] = CONJURE;
                action.params[step][1] = 3;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = TELEPORT;
                action.params[step][1] = 6;
                action.params[step][2] = FOSSILS;
                step++;
            }
        }
        
        if (lev == 1)
        {
            action.type = MIRACLE;
            
            if (fogOfWar)
            {
                action.params[step][0] = REVEAL;
                action.params[step][1] = 2;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = TELEPORT;
                action.params[step][1] = 4;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = LIGHTNING;
                action.params[step][1] = 7;
                action.params[step][2] = FOSSILS;
                step++;
            }
            else
            {
                action.params[step][0] = CONJURE;
                action.params[step][1] = 2;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = TELEPORT;
                action.params[step][1] = 5;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = LIGHTNING;
                action.params[step][1] = 9;
                action.params[step][2] = FOSSILS;
                step++;
            }
        }
        
        if (lev == 2)
        {
            action.type = MIRACLE;
            
            if (fogOfWar)
            {
                action.params[step][0] = REVEAL;
                action.params[step][1] = 1;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = TELEPORT;
                action.params[step][1] = 3;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = LIGHTNING;
                action.params[step][1] = 4;
                action.params[step][2] = FOSSILS;
                step++;
            }
            else
            {
                action.params[step][0] = CONJURE;
                action.params[step][1] = 1;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = TELEPORT;
                action.params[step][1] = 4;
                action.params[step][2] = FOSSILS;
                step++;
                action.params[step][0] = LIGHTNING;
                action.params[step][1] = 6;
                action.params[step][2] = FOSSILS;
                step++;
            }
        }
    }
}
