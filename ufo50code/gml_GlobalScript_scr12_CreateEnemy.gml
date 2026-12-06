function scr12_CreateEnemy(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
{
    enemy.name = arg0;
    enemy.size = arg1;
    
    if (arg1 == 1)
    {
        enemy.sprite_index = s12_eBig;
        enemy.item1 = o12__Game.MONEY_SYMBOL + string(rand(20, 100));
        enemy.item2 = "OINTMENT";
    }
    else if (arg1 == 2)
    {
        enemy.sprite_index = s12_eGiant;
        enemy.item1 = o12__Game.MONEY_SYMBOL + string(rand(100, 500));
        enemy.item2 = "MEDKIT";
    }
    else if (arg1 == 3)
    {
        enemy.sprite_index = s12_eColossal;
        enemy.item1 = o12__Game.MONEY_SYMBOL + string(rand(250, 1200));
        enemy.item2 = "COFFEE";
    }
    
    enemy.type = arg2;
    enemy.xp = arg3;
    enemy.teeth = arg4;
    enemy.hpMax = arg5;
    enemy.hp = enemy.hpMax;
    enemy.atkMax = arg6;
    enemy.defMax = arg7;
    enemy.evdMax = arg8;
    enemy.spdMax = arg9;
    enemy.atk = enemy.atkMax;
    enemy.def = enemy.defMax;
    enemy.evd = enemy.evdMax;
    enemy.spd = enemy.spdMax;
    enemy.battleID = arg10;
    enemies[arg10] = enemy.id;
    battleXP += enemy.xp;
    battleTeeth += enemy.teeth;
}
