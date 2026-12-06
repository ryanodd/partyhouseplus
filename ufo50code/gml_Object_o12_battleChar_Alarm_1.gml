if (!poisoned && !stunned && !confused)
    instance_create(x + rand(0, 32), y + 8, o12_BattleFXPuff);

if (o12__Game.party[partyID].hp > 0)
    alarm[1] = 60;
