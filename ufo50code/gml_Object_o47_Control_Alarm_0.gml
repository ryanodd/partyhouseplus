var esI;

while (true)
{
    var esP = esPosition[level][enemyNum];
    var esET = esEnemyType[level][enemyNum];
    esI = esInterval[level][enemyNum];
    var enposx = 1;
    var enposy = 1;
    
    if (esP != -1)
    {
        if (esP < 1000)
        {
            if (esP > 0)
            {
                enposx = 432;
                enposy = esP;
            }
            else
            {
                enposx = -48;
                enposy = abs(esP);
            }
        }
        else
        {
            enposx = esP - 1000;
            enposy = -48;
        }
    }
    
    if (esET != -1)
    {
        var _enemy = instance_create(enposx, enposy, esET);
        
        if (verify(_enemy))
        {
            if (_enemy.object_index == o47_Zeppelin || _enemy.object_index == o47_BossSphere || _enemy.object_index == o47_MoonSequence || _enemy.object_index == o47_KingSquid)
                scrBGM(bgm47_boss);
        }
        
        enemyNum++;
    }
    
    if (esI > 0)
        break;
}

alarm[0] = esI;
