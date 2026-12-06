function scr19_EnemySetLoad(arg0)
{
    eCount = 0;
    relicRewardType = -1;
    relicRewardChance = 0;
    canEscape = true;
    
    switch (arg0)
    {
        case 10:
            scr19_EnemyData(10);
            scr19_EnemyData(10);
            relicRewardType = 4;
            relicRewardChance = 20;
            break;
        
        case 11:
            scr19_EnemyData(11);
            relicRewardType = 2;
            relicRewardChance = 25;
            break;
        
        case 12:
            scr19_EnemyData(12);
            relicRewardType = 0;
            relicRewardChance = 20;
            break;
        
        case 13:
            scr19_EnemyData(10);
            break;
        
        case 14:
            scr19_EnemyData(13);
            scr19_EnemyData(13);
            scr19_EnemyData(13);
            relicRewardType = 0;
            relicRewardChance = 20;
            break;
        
        case 15:
            scr19_EnemyData(13);
            scr19_EnemyData(11);
            scr19_EnemyData(13);
            relicRewardType = 2;
            relicRewardChance = 50;
            break;
        
        case 20:
            scr19_EnemyData(10);
            scr19_EnemyData(20);
            scr19_EnemyData(10);
            relicRewardType = 4;
            relicRewardChance = 50;
            break;
        
        case 21:
            scr19_EnemyData(20);
            scr19_EnemyData(20);
            relicRewardType = 3;
            relicRewardChance = 30;
            break;
        
        case 22:
            scr19_EnemyData(10);
            scr19_EnemyData(10);
            scr19_EnemyData(12);
            scr19_EnemyData(10);
            relicRewardType = 4;
            relicRewardChance = 50;
            break;
        
        case 23:
            scr19_EnemyData(12);
            scr19_EnemyData(21);
            scr19_EnemyData(12);
            relicRewardType = 0;
            relicRewardChance = 50;
            break;
        
        case 30:
            scr19_EnemyData(30);
            relicRewardType = 3;
            relicRewardChance = 50;
            break;
        
        case 31:
            scr19_EnemyData(30);
            scr19_EnemyData(60);
            relicRewardType = 3;
            relicRewardChance = 50;
            break;
        
        case 32:
            scr19_EnemyData(32);
            scr19_EnemyData(31);
            scr19_EnemyData(31);
            break;
        
        case 33:
            scr19_EnemyData(70);
            scr19_EnemyData(31);
            scr19_EnemyData(70);
            break;
        
        case 40:
            scr19_EnemyData(40);
            scr19_EnemyData(40);
            relicRewardType = 1;
            relicRewardChance = 25;
            break;
        
        case 41:
            scr19_EnemyData(40);
            scr19_EnemyData(40);
            scr19_EnemyData(40);
            relicRewardType = 1;
            relicRewardChance = 35;
            break;
        
        case 42:
            scr19_EnemyData(40);
            scr19_EnemyData(42);
            relicRewardType = 2;
            relicRewardChance = 40;
            break;
        
        case 43:
            scr19_EnemyData(41);
            scr19_EnemyData(42);
            relicRewardType = 2;
            relicRewardChance = 40;
            break;
        
        case 44:
            scr19_EnemyData(41);
            scr19_EnemyData(41);
            scr19_EnemyData(41);
            break;
        
        case 50:
            scr19_EnemyData(61);
            scr19_EnemyData(13);
            scr19_EnemyData(13);
            scr19_EnemyData(61);
            break;
        
        case 51:
            scr19_EnemyData(61);
            scr19_EnemyData(61);
            scr19_EnemyData(61);
            break;
        
        case 60:
            scr19_EnemyData(61);
            scr19_EnemyData(60);
            scr19_EnemyData(61);
            relicRewardType = 5;
            relicRewardChance = 25;
            break;
        
        case 61:
            scr19_EnemyData(60);
            scr19_EnemyData(60);
            relicRewardType = 5;
            relicRewardChance = 25;
            break;
        
        case 62:
            scr19_EnemyData(62);
            scr19_EnemyData(61);
            scr19_EnemyData(62);
            break;
        
        case 63:
            scr19_EnemyData(62);
            scr19_EnemyData(62);
            scr19_EnemyData(62);
            scr19_EnemyData(62);
            break;
        
        case 70:
            scr19_EnemyData(70);
            scr19_EnemyData(70);
            relicRewardType = 1;
            relicRewardChance = 20;
            break;
        
        case 71:
            scr19_EnemyData(12);
            scr19_EnemyData(71);
            scr19_EnemyData(70);
            scr19_EnemyData(12);
            relicRewardType = 1;
            relicRewardChance = 20;
            break;
        
        case 72:
            scr19_EnemyData(71);
            scr19_EnemyData(72);
            scr19_EnemyData(71);
            scr19_EnemyData(72);
            relicRewardType = 3;
            relicRewardChance = 50;
            break;
        
        case 73:
            scr19_EnemyData(71);
            scr19_EnemyData(71);
            scr19_EnemyData(71);
            break;
        
        case 90:
            scr19_EnemyData(12);
            scr19_EnemyData(90);
            scr19_EnemyData(12);
            relicRewardType = 6;
            relicRewardChance = 100;
            canEscape = false;
            break;
        
        case 91:
            scr19_EnemyData(92);
            scr19_EnemyData(91);
            scr19_EnemyData(91);
            scr19_EnemyData(92);
            canEscape = false;
            break;
    }
    
    switch (eCount)
    {
        case 1:
            eX[0] = 168;
            break;
        
        case 2:
            eX[0] = 120;
            eX[1] = 216;
            break;
        
        case 3:
            eX[0] = 80;
            eX[1] = 168;
            eX[2] = 256;
            break;
        
        case 4:
            eX[0] = 48;
            eX[1] = 128;
            eX[2] = 208;
            eX[3] = 288;
            break;
    }
}
