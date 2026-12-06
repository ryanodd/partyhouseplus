function scr12_SetupSmallEnemy(arg0, arg1)
{
    var enemyName = arg0;
    var enemyNew = arg1;
    
    if (enemyName == "MOLE RAT")
    {
        enemyNew.type = 0;
        enemyNew.xp = 4;
        enemyNew.teeth = 4;
        enemyNew.hpMax = 12;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 6;
        enemyNew.defMax = 8;
        enemyNew.evdMax = 6;
        enemyNew.spdMax = rand(20, 30);
    }
    else if (enemyName == "PLAGRAT")
    {
        enemyNew.type = 22;
        enemyNew.xp = 130;
        enemyNew.teeth = 98;
        enemyNew.hpMax = 60;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 56;
        enemyNew.defMax = 24;
        enemyNew.evdMax = 10;
        enemyNew.spdMax = rand(30, 40);
        enemyNew.spNum = 1;
        enemyNew.spChance = 30;
        enemyNew.spName[0] = "BITE";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_POISON;
    }
    else if (enemyName == "TUMBLEWEED")
    {
        enemyNew.type = 1;
        enemyNew.xp = 6;
        enemyNew.teeth = 3;
        enemyNew.hpMax = 16;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 6;
        enemyNew.defMax = 4;
        enemyNew.evdMax = 18;
        enemyNew.spdMax = rand(30, 50);
    }
    else if (enemyName == "BOGWAD")
    {
        enemyNew.type = 26;
        enemyNew.xp = 44;
        enemyNew.teeth = 2;
        enemyNew.hpMax = 19;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 24;
        enemyNew.defMax = 10;
        enemyNew.evdMax = 20;
        enemyNew.spdMax = rand(30, 60);
    }
    else if (enemyName == "ROBBER")
    {
        enemyNew.type = 2;
        enemyNew.xp = 10;
        enemyNew.teeth = 12;
        enemyNew.hpMax = 32;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 10;
        enemyNew.defMax = 8;
        enemyNew.evdMax = 8;
        enemyNew.spdMax = rand(10, 25);
        enemyNew.item1 = o12__Game.MONEY_SYMBOL + string(rand(1, 10));
        enemyNew.item2 = "i WORN";
    }
    else if (enemyName == "BANDIT")
    {
        enemyNew.type = 4;
        enemyNew.xp = 80;
        enemyNew.teeth = 66;
        enemyNew.hpMax = 40;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 31;
        enemyNew.defMax = 12;
        enemyNew.evdMax = 8;
        enemyNew.spdMax = rand(20, 40);
        enemyNew.item1 = o12__Game.MONEY_SYMBOL + string(rand(10, 30));
        enemyNew.item2 = "a PEPPRBOX";
    }
    else if (enemyName == "OUTLAW")
    {
        enemyNew.type = 31;
        enemyNew.xp = 300;
        enemyNew.teeth = 199;
        enemyNew.hpMax = 200;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 66;
        enemyNew.defMax = 24;
        enemyNew.evdMax = 12;
        enemyNew.spdMax = rand(30, 50);
        enemyNew.numShots = 2;
        enemyNew.item1 = o12__Game.MONEY_SYMBOL + string(rand(40, 100));
        enemyNew.item2 = "a SIDEWIND";
    }
    else if (enemyName == "GUNSLINGER" || enemyName == "POSSUM")
    {
        enemyNew.type = 32;
        enemyNew.xp = 544;
        enemyNew.teeth = 362;
        enemyNew.hpMax = 300;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 71;
        enemyNew.defMax = 39;
        enemyNew.evdMax = 12;
        enemyNew.spdMax = rand(30, 50);
        enemyNew.numShots = 4;
        enemyNew.item1 = o12__Game.MONEY_SYMBOL + string(rand(80, 200));
        enemyNew.item2 = "a PEACEMKR";
    }
    else if (enemyName == "HAWK")
    {
        enemyNew.type = 5;
        enemyNew.xp = 8;
        enemyNew.teeth = 6;
        enemyNew.hpMax = 24;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 8;
        enemyNew.defMax = 4;
        enemyNew.evdMax = 15;
        enemyNew.spdMax = rand(30, 60);
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "CLAWS";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_BLIND;
    }
    else if (enemyName == "EAGLE")
    {
        enemyNew.type = 18;
        enemyNew.xp = 78;
        enemyNew.teeth = 34;
        enemyNew.hpMax = 64;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 36;
        enemyNew.defMax = 15;
        enemyNew.evdMax = 21;
        enemyNew.spdMax = rand(40, 60);
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "CLAWS";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_BLIND;
    }
    else if (enemyName == "CROW")
    {
        enemyNew.type = 36;
        enemyNew.xp = 500;
        enemyNew.teeth = 201;
        enemyNew.hpMax = 150;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 70;
        enemyNew.defMax = 12;
        enemyNew.evdMax = 50;
        enemyNew.spdMax = rand(50, 60);
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "CLAWS";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_BLIND;
    }
    else if (enemyName == "ALP")
    {
        enemyNew.type = 3;
        enemyNew.xp = 20;
        enemyNew.teeth = 13;
        enemyNew.hpMax = 40;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 16;
        enemyNew.defMax = 6;
        enemyNew.evdMax = 14;
        enemyNew.spdMax = rand(20, 40);
        enemyNew.item1 = o12__Game.MONEY_SYMBOL + string(rand(1, 10));
        enemyNew.item2 = "IRON ORE";
    }
    else if (enemyName == "W.ALP")
    {
        enemyNew.type = 27;
        enemyNew.xp = 598;
        enemyNew.teeth = 800;
        enemyNew.hpMax = 330;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 113;
        enemyNew.defMax = 32;
        enemyNew.evdMax = 12;
        enemyNew.spdMax = rand(20, 40);
        enemyNew.item1 = "TOPAZ";
        enemyNew.item2 = "k MINE";
    }
    else if (enemyName == "BAT")
    {
        enemyNew.type = 6;
        enemyNew.xp = 12;
        enemyNew.teeth = 4;
        enemyNew.hpMax = 20;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 10;
        enemyNew.defMax = 2;
        enemyNew.evdMax = 25;
        enemyNew.spdMax = rand(40, 50);
        enemyNew.spNum = 1;
        enemyNew.spChance = 60;
        enemyNew.spName[0] = "LEECH";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_LEECH;
    }
    else if (enemyName == "VAMP BAT")
    {
        enemyNew.type = 21;
        enemyNew.xp = 201;
        enemyNew.teeth = 44;
        enemyNew.hpMax = 108;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 60;
        enemyNew.defMax = 8;
        enemyNew.evdMax = 36;
        enemyNew.spdMax = rand(40, 65);
        enemyNew.spNum = 1;
        enemyNew.spChance = 70;
        enemyNew.spName[0] = "LEECH";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_LEECH;
    }
    else if (enemyName == "MOLD")
    {
        enemyNew.type = 10;
        enemyNew.xp = 10;
        enemyNew.teeth = 0;
        enemyNew.hpMax = 6;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 12;
        enemyNew.defMax = 16;
        enemyNew.evdMax = 2;
        enemyNew.spdMax = rand(5, 60);
    }
    else if (enemyName == "FUNGUS")
    {
        enemyNew.type = 33;
        enemyNew.xp = 78;
        enemyNew.teeth = 0;
        enemyNew.hpMax = 90;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 36;
        enemyNew.defMax = 30;
        enemyNew.evdMax = 2;
        enemyNew.spdMax = rand(5, 70);
        enemyNew.spNum = 1;
        enemyNew.spChance = 60;
        enemyNew.spName[0] = "SPORE";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_POISON;
    }
    else if (enemyName == "CLOT")
    {
        enemyNew.type = 34;
        enemyNew.xp = 400;
        enemyNew.teeth = 0;
        enemyNew.hpMax = 222;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 90;
        enemyNew.defMax = 50;
        enemyNew.evdMax = 4;
        enemyNew.spdMax = rand(5, 10);
        enemyNew.spNum = 2;
        enemyNew.spName[0] = "REGROWTH";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_HEAL_SELF;
        enemyNew.spName[1] = "MITOSIS";
        enemyNew.spEffect[1] = o12__Game.ENEMY_SP_SUMMON;
        enemyNew.summonType = "CLOT";
    }
    else if (enemyName == "COYOTE")
    {
        enemyNew.type = 8;
        enemyNew.xp = 35;
        enemyNew.teeth = 21;
        enemyNew.hpMax = 36;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 15;
        enemyNew.defMax = 6;
        enemyNew.evdMax = 15;
        enemyNew.spdMax = rand(20, 40);
    }
    else if (enemyName == "R.COYOTE")
    {
        enemyNew.type = 17;
        enemyNew.xp = 103;
        enemyNew.teeth = 21;
        enemyNew.hpMax = 47;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 24;
        enemyNew.defMax = 10;
        enemyNew.evdMax = 17;
        enemyNew.spdMax = rand(20, 40);
        enemyNew.numShots = 2;
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "HOWL";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_SUMMON;
        enemyNew.summonType = "COYOTE";
    }
    else if (enemyName == "JACKALOP")
    {
        enemyNew.type = 28;
        enemyNew.xp = 100;
        enemyNew.teeth = 100;
        enemyNew.hpMax = 100;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 40;
        enemyNew.defMax = 20;
        enemyNew.evdMax = 25;
        enemyNew.spdMax = rand(30, 50);
    }
    else if (enemyName == "JUMP BEAN")
    {
        enemyNew.type = 29;
        enemyNew.xp = 12000;
        enemyNew.teeth = 0;
        enemyNew.hpMax = 2000;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 10;
        enemyNew.defMax = 10;
        enemyNew.evdMax = 90;
        enemyNew.spdMax = rand(70, 99);
        enemyNew.spNum = 2;
        enemyNew.spChance = 50;
        enemyNew.spName[0] = "CHARM";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_CONFUSE;
        enemyNew.spName[1] = "FLEE";
        enemyNew.spEffect[1] = o12__Game.ENEMY_SP_FLEE;
    }
    else if (enemyName == "MOONCAT")
    {
        enemyNew.type = 30;
        enemyNew.xp = 24000;
        enemyNew.teeth = 0;
        enemyNew.hpMax = 4000;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 120;
        enemyNew.defMax = 20;
        enemyNew.evdMax = 90;
        enemyNew.spdMax = rand(70, 99);
        enemyNew.spNum = 3;
        enemyNew.spChance = 60;
        enemyNew.spName[0] = "CHARM";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_CONFUSE;
        enemyNew.spName[1] = "FLEE";
        enemyNew.spEffect[1] = o12__Game.ENEMY_SP_FLEE;
        enemyNew.spName[2] = "HEAL";
        enemyNew.spEffect[2] = o12__Game.ENEMY_SP_HEAL_SELF;
    }
    else if (enemyName == "DUST DEVIL")
    {
        enemyNew.type = 9;
        enemyNew.xp = 73;
        enemyNew.teeth = 10;
        enemyNew.hpMax = 48;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 29;
        enemyNew.defMax = 8;
        enemyNew.evdMax = 40;
        enemyNew.spdMax = rand(50, 70);
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "SPIN";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_RAISE_SELF_ATK;
    }
    else if (enemyName == "TORNADO")
    {
        enemyNew.type = 19;
        enemyNew.xp = 290;
        enemyNew.teeth = 36;
        enemyNew.hpMax = 90;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 64;
        enemyNew.defMax = 12;
        enemyNew.evdMax = 60;
        enemyNew.spdMax = rand(50, 70);
        enemyNew.numShots = 2;
    }
    else if (enemyName == "IMPLING")
    {
        enemyNew.type = 11;
        enemyNew.xp = 49;
        enemyNew.teeth = 49;
        enemyNew.hpMax = 40;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 27;
        enemyNew.defMax = 12;
        enemyNew.evdMax = 12;
        enemyNew.spdMax = rand(20, 50);
        enemyNew.spNum = 1;
        enemyNew.spChance = 10;
        enemyNew.spName[0] = "FRENZY";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_CRIT;
    }
    else if (enemyName == "DEMONOID")
    {
        enemyNew.type = 25;
        enemyNew.xp = 164;
        enemyNew.teeth = 164;
        enemyNew.hpMax = 120;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 72;
        enemyNew.defMax = 16;
        enemyNew.evdMax = 12;
        enemyNew.spdMax = rand(30, 40);
    }
    else if (enemyName == "INCUBUS")
    {
        enemyNew.type = 37;
        enemyNew.xp = 701;
        enemyNew.teeth = 701;
        enemyNew.hpMax = 166;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 106;
        enemyNew.defMax = 18;
        enemyNew.evdMax = 16;
        enemyNew.spdMax = rand(30, 60);
        enemyNew.numShots = 2;
    }
    else if (enemyName == "LECHUZA")
    {
        enemyNew.type = 12;
        enemyNew.xp = 600;
        enemyNew.teeth = 124;
        enemyNew.hpMax = 100;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 110;
        enemyNew.defMax = 8;
        enemyNew.evdMax = 24;
        enemyNew.spdMax = rand(30, 60);
    }
    else if (enemyName == "FAMILIAR")
    {
        enemyNew.type = 20;
        enemyNew.xp = 501;
        enemyNew.teeth = 348;
        enemyNew.hpMax = 250;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 999;
        enemyNew.defMax = 16;
        enemyNew.evdMax = 40;
        enemyNew.spdMax = rand(30, 40);
        enemyNew.spNum = 1;
        enemyNew.spChance = 100;
        enemyNew.spName[0] = "LICK";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_HEAL_ALLY;
    }
    else if (enemyName == "HELLBIRD")
    {
        enemyNew.type = 44;
        enemyNew.xp = 599;
        enemyNew.teeth = 238;
        enemyNew.hpMax = 144;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 86;
        enemyNew.defMax = 20;
        enemyNew.evdMax = 34;
        enemyNew.spdMax = rand(50, 80);
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "GAZE";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_PARALYZE;
    }
    else if (enemyName == "WRAITH")
    {
        enemyNew.type = 41;
        enemyNew.xp = 1313;
        enemyNew.teeth = 0;
        enemyNew.hpMax = 240;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 130;
        enemyNew.defMax = 10;
        enemyNew.evdMax = 50;
        enemyNew.spdMax = rand(50, 80);
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "WHISTLE";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_SUMMON;
        enemyNew.summonType = "SHADOW";
    }
    else if (enemyName == "SHADOW")
    {
        enemyNew.type = 14;
        enemyNew.xp = 606;
        enemyNew.teeth = 0;
        enemyNew.hpMax = 106;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 94;
        enemyNew.defMax = 0;
        enemyNew.evdMax = 65;
        enemyNew.spdMax = rand(60, 90);
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "FLEE";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_FLEE;
    }
    else if (enemyName == "GHOST")
    {
        enemyNew.type = 16;
        enemyNew.xp = 1560;
        enemyNew.teeth = 0;
        enemyNew.numShots = 6;
        enemyNew.hpMax = 800;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 88;
        enemyNew.defMax = 6;
        enemyNew.evdMax = 35;
        enemyNew.spdMax = rand(5, 40);
    }
    else if (enemyName == "HORROR")
    {
        enemyNew.type = 23;
        enemyNew.xp = 651;
        enemyNew.teeth = 500;
        enemyNew.hpMax = 210;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 90;
        enemyNew.defMax = 11;
        enemyNew.evdMax = 19;
        enemyNew.spdMax = rand(20, 80);
        enemyNew.spNum = 5;
        enemyNew.spName[0] = "EXHALE";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_POISON;
        enemyNew.spName[1] = "EXHALE";
        enemyNew.spEffect[1] = o12__Game.ENEMY_SP_PARTY_POISON;
        enemyNew.spName[2] = "EXHALE";
        enemyNew.spEffect[2] = o12__Game.ENEMY_SP_BLIND;
        enemyNew.spName[3] = "EXHALE";
        enemyNew.spEffect[3] = o12__Game.ENEMY_SP_PARALYZE;
        enemyNew.spName[4] = "EXHALE";
        enemyNew.spEffect[4] = o12__Game.ENEMY_SP_LOWER_DEF;
        enemyNew.spName[5] = "EXHALE";
        enemyNew.spEffect[5] = o12__Game.ENEMY_SP_INSTANT_DEATH;
    }
    else if (enemyName == "FORSAKEN")
    {
        enemyNew.type = 7;
        enemyNew.xp = 92;
        enemyNew.teeth = 56;
        enemyNew.hpMax = 60;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 25;
        enemyNew.defMax = 26;
        enemyNew.evdMax = 4;
        enemyNew.spdMax = rand(5, 30);
    }
    else if (enemyName == "BLIGHTED")
    {
        enemyNew.type = 38;
        enemyNew.xp = 971;
        enemyNew.teeth = 890;
        enemyNew.hpMax = 350;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 106;
        enemyNew.defMax = 49;
        enemyNew.evdMax = 8;
        enemyNew.spdMax = rand(10, 20);
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "PUS";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_HEAL_SELF;
    }
    else if (enemyName == "LOST SOUL")
    {
        enemyNew.type = 43;
        enemyNew.xp = 1156;
        enemyNew.teeth = 300;
        enemyNew.hpMax = 246;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 123;
        enemyNew.defMax = 111;
        enemyNew.evdMax = 8;
        enemyNew.spdMax = rand(10, 60);
    }
    else if (enemyName == "SKINWALKER")
    {
        enemyNew.type = 15;
        enemyNew.xp = 1736;
        enemyNew.teeth = 900;
        enemyNew.hpMax = 190;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 102;
        enemyNew.defMax = 31;
        enemyNew.evdMax = 24;
        enemyNew.spdMax = rand(30, 70);
        enemyNew.numShots = 2;
        enemyNew.spNum = 1;
        enemyNew.spChance = 30;
        enemyNew.spName[0] = "WAIL";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_CONFUSE;
    }
    else if (enemyName == "HANGMAN")
    {
        enemyNew.type = 13;
        enemyNew.xp = 440;
        enemyNew.teeth = 800;
        enemyNew.hpMax = 126;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 90;
        enemyNew.defMax = 19;
        enemyNew.evdMax = 16;
        enemyNew.spdMax = rand(30, 45);
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "GARROTE";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_INSTANT_DEATH;
    }
    else if (enemyName == "ASSASSIN")
    {
        enemyNew.type = 45;
        enemyNew.xp = 2020;
        enemyNew.teeth = 1010;
        enemyNew.hpMax = 321;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 180;
        enemyNew.defMax = 36;
        enemyNew.evdMax = 36;
        enemyNew.spdMax = rand(30, 45);
        enemyNew.spChance = 65;
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "GARROTE";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_INSTANT_DEATH;
        enemyNew.item1 = o12__Game.MONEY_SYMBOL + string(rand(1000, 5000));
        enemyNew.item2 = "DIAMOND";
    }
    else if (enemyName == "BLACK WIND")
    {
        enemyNew.type = 39;
        enemyNew.xp = 789;
        enemyNew.teeth = 80;
        enemyNew.hpMax = 171;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 92;
        enemyNew.defMax = 24;
        enemyNew.evdMax = 60;
        enemyNew.spdMax = rand(50, 70);
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "DEAD AIR";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_PARTY_POISON;
    }
    else if (enemyName == "DUSTBALL")
    {
        enemyNew.type = 40;
        enemyNew.xp = 504;
        enemyNew.teeth = 10;
        enemyNew.hpMax = 99;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 71;
        enemyNew.defMax = 40;
        enemyNew.evdMax = 80;
        enemyNew.spdMax = rand(40, 70);
        enemyNew.numShots = 2;
        enemyNew.spChance = 50;
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "DEBRIS";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_BLIND;
    }
    else if (enemyName == "BEHEADED")
    {
        enemyNew.type = 42;
        enemyNew.xp = 1300;
        enemyNew.teeth = 260;
        enemyNew.hpMax = 280;
        enemyNew.hp = enemyNew.hpMax;
        enemyNew.atkMax = 120;
        enemyNew.defMax = 37;
        enemyNew.evdMax = 13;
        enemyNew.spdMax = rand(20, 30);
        enemyNew.spChance = 75;
        enemyNew.spNum = 1;
        enemyNew.spName[0] = "NEEDLE";
        enemyNew.spEffect[0] = o12__Game.ENEMY_SP_LEECH;
    }
    
    if (instance_exists(enemyNew))
    {
        if (enemyNew.item1 == "HERB")
            enemyNew.item1 = o12__Game.MONEY_SYMBOL + string(rand(1, 5) * floor(enemyNew.hpMax / 10));
    }
}
