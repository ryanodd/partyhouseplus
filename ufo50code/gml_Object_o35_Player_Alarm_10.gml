if (!mainBody)
    exit;

if (o35_Game.gameState == UnknownEnum.Value_1)
{
    if (tiredCount == 0 && o35_Game.isPoisoned)
    {
        alarm[10] = 8;
        exit;
    }
    
    if (o35_Game.stam < o35_Game.stamMax)
    {
        o35_Game.stam += 1;
        
        if (regenHp && (o35_Game.stam % 5) == 0 && o35_Game.hp < o35_Game.combatStartHp && o35_Game.hp > 1)
            o35_Game.hp += 1;
    }
}

if (stamCount == 0)
    alarm[10] = ceil((8 + o35_Game.isPoisoned) * stamChargeRate);

enum UnknownEnum
{
    Value_1 = 1
}
