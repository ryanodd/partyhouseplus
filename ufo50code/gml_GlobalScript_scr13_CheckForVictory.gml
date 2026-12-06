function scr13_CheckForVictory()
{
    if (!verify(currLevel))
        return false;
    
    var numEscaped = 0;
    
    with (o13_Horse)
        numEscaped += riderIndex;
    
    var needToEscape = false;
    
    if (currLevel.horse != false && instance_number(o13_Robber) > 0)
        needToEscape = true;
    
    var activeInAir = false;
    
    with (activeChar)
    {
        if (!onGround && !onLadder)
            activeInAir = true;
    }
    
    var moneyLeft = 0;
    
    with (o13_Officer)
        moneyLeft += abs(objHasMoney);
    
    with (o13__Pickup)
        moneyLeft += abs(objHasMoney);
    
    with (o13__Thrown)
        moneyLeft += abs(objHasMoney);
    
    with (o13_Coin)
        moneyLeft++;
    
    var sheriffDead = false;
    
    with (o13_Sheriff)
    {
        if (hp <= 0)
            sheriffDead = true;
    }
    
    if (!instance_exists(o13_Sheriff))
        sheriffDead = true;
    
    if (numPlayers == 1)
    {
        if (outlawPerished)
        {
            winner = 2;
            endCondition = END_P1_DEAD;
        }
        else if (stolenMoney >= currLevel.moneyGoal && !needToEscape && currLevel.moneyGoal > 0)
        {
            winner = 1;
            endCondition = END_MONEY_STOLEN;
        }
        else if (instance_number(o13_Officer) == 0 && currLevel.killMission == KILL_ALL && !needToEscape)
        {
            winner = 1;
            endCondition = END_KILL_ALL;
        }
        else if (hitSwitch && currLevel.killMission == KILL_SWITCH && !needToEscape)
        {
            winner = 1;
            endCondition = END_KILL_SWITCH;
        }
        else if (bulletSupply[1] == bulletMax && currLevel.killMission == KILL_AMMO && !needToEscape)
        {
            winner = 1;
            endCondition = END_KILL_AMMO;
        }
        else if (bulletSupply[1] < bulletMax && currLevel.killMission == KILL_AMMO && !needToEscape)
        {
            winner = 2;
            endCondition = END_NOT_ENOUGH_AMMO;
        }
        else if (sheriffDead && currLevel.killMission == KILL_SHERIFF && !needToEscape)
        {
            winner = 1;
            endCondition = END_KILLED_SHERIFF;
        }
        else if (instance_number(o13_Officer) < totalOfficers && currLevel.killMission == KILL_NONE)
        {
            winner = 2;
            endCondition = END_CASUALTY;
        }
        else if (numEscaped > 0 && instance_number(o13_Robber) == 0)
        {
            winner = 2;
            endCondition = END_LEFT_WITHOUT_MONEY;
        }
        else if ((stolenMoney + moneyLeft) < currLevel.moneyGoal)
        {
            winner = 2;
            endCondition = END_LOST_MONEY;
        }
        else if (matchTimer >= (currLevel.timeLimit * 60) && !activeInAir)
        {
            winner = 2;
            endCondition = END_TIME_OUT;
        }
        
        return winner;
    }
    else if (numPlayers == 2)
    {
        unitTotal[1] = 0;
        unitTotal[2] = 0;
        
        with (o13__Character)
            other.unitTotal[team]++;
        
        if (unitTotal[1] == 0 && unitTotal[2] > 0)
        {
            winner = 2;
            
            if (numEscaped == 0)
                endCondition = END_P1_ALL_DEAD;
            else
                endCondition = END_LEFT_WITHOUT_MONEY;
        }
        else if (unitTotal[2] == 0 && unitTotal[1] > 0)
        {
            winner = 1;
            endCondition = END_P2_DEAD;
        }
        else if (unitTotal[1] == 0 && unitTotal[2] == 0)
        {
            winner = 3;
            endCondition = END_DRAW;
        }
        else if (turnCounter >= (TURN_COUNT_2P + 1))
        {
            winner = 2;
            endCondition = END_TIME_OUT;
        }
        else if (stolenMoney >= currLevel.moneyGoal && !needToEscape)
        {
            winner = 1;
            endCondition = END_MONEY_STOLEN;
        }
        else if ((stolenMoney + moneyLeft) < currLevel.moneyGoal)
        {
            winner = 3;
            endCondition = END_LOST_MONEY;
        }
        
        return winner;
    }
}
