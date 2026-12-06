function scr19_EnemyAI(arg0)
{
    var nextMove = -1;
    var previousMove = eActionPrev[eCurr];
    
    switch (arg0)
    {
        case 10:
            if (scrIRandomRange(0, 6) == 0)
                nextMove = ACTION_PASS;
            else
                nextMove = ACTION_ATTACK;
            
            break;
        
        case 11:
            nextMove = scrChoose(ACTION_ATTACK, ACTION_PASS);
            break;
        
        case 12:
            if (scrIRandomRange(0, 2) == 0)
                nextMove = ACTION_HEAL;
            else
                nextMove = ACTION_ATTACK;
            
            break;
        
        case 13:
            if (previousMove != ACTION_ATTACK_DOUBLE)
                nextMove = scrChoose(ACTION_ATTACK, ACTION_ATTACK_DOUBLE);
            else
                nextMove = ACTION_ATTACK;
            
            break;
        
        case 20:
            if (previousMove != ACTION_ATTACK_DOUBLE)
                nextMove = ACTION_ATTACK_DOUBLE;
            else
                nextMove = ACTION_ATTACK;
            
            break;
        
        case 21:
            if (previousMove != ACTION_HIDE)
                nextMove = scrChoose(ACTION_ATTACK, ACTION_ATTACK, ACTION_HIDE);
            else
                nextMove = scrChoose(ACTION_HIDE, ACTION_EXPOSE);
            
            break;
        
        case 30:
            nextMove = ACTION_ATTACK_WEAKEST;
            break;
        
        case 31:
            nextMove = ACTION_ATTACK;
            break;
        
        case 32:
            if (previousMove != ACTION_ATTACK_DOUBLE)
                nextMove = scrChoose(ACTION_ATTACK, ACTION_ATTACK_DOUBLE);
            else
                nextMove = ACTION_ATTACK;
            
            break;
        
        case 40:
            nextMove = ACTION_ATTACK;
            break;
        
        case 41:
            if (scrIRandomRange(0, 6) == 0)
                nextMove = ACTION_PASS;
            else
                nextMove = ACTION_ATTACK;
            
            break;
        
        case 42:
            if (previousMove != ACTION_ARM)
                nextMove = ACTION_ARM;
            else
                nextMove = ACTION_ATTACK_TARGETED;
            
            break;
        
        case 60:
            var canRevive = false;
            
            for (var i = 0; i < eCount; i++)
            {
                if (!eAlive[i])
                {
                    canRevive = true;
                    break;
                }
            }
            
            if (canRevive && scrIRandomRange(0, 1) == 0)
                nextMove = ACTION_REVIVE;
            else
                nextMove = scrChoose(ACTION_ATTACK, ACTION_HEAL);
            
            break;
        
        case 61:
            if (previousMove == ACTION_ARM)
                nextMove = ACTION_ATTACK_TARGETED;
            else
                nextMove = scrChoose(ACTION_ATTACK, ACTION_ARM);
            
            break;
        
        case 62:
            nextMove = ACTION_ATTACK;
            break;
        
        case 70:
            nextMove = ACTION_ATTACK;
            break;
        
        case 71:
            nextMove = ACTION_ATTACK_WEAKEST;
            break;
        
        case 72:
            nextMove = scrChoose(ACTION_ATTACK, ACTION_PASS);
            break;
        
        case 90:
            var canRevive = false;
            
            for (var i = 0; i < eCount; i++)
            {
                if (!eAlive[i])
                {
                    canRevive = true;
                    break;
                }
            }
            
            if (canRevive && scrIRandomRange(0, 5) == 0)
                nextMove = ACTION_REVIVE;
            else if (scrIRandomRange(0, 1) == 0 && previousMove != ACTION_ATTACK_DOUBLE)
                nextMove = ACTION_ATTACK_DOUBLE;
            else
                nextMove = ACTION_ATTACK;
            
            break;
        
        case 91:
            if (scrIRandomRange(0, 2) == 0)
                nextMove = ACTION_HEAL;
            else
                nextMove = ACTION_ATTACK;
            
            break;
        
        case 92:
            if (previousMove != ACTION_ARM)
                nextMove = ACTION_ARM;
            else
                nextMove = ACTION_ATTACK_TARGETED;
            
            break;
    }
    
    return nextMove;
}
