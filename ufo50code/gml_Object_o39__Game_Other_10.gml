with (o39_aKiller)
    instance_destroy();

if (scr39_InvHas("THE CROSSBOW BOLT"))
    killerMeet = 3;
else if ((deaths + escapes) >= 2)
    killerMeet = 4;
else
    killerMeet = 3;

if (killerHit < 3)
    killerGuard = false;

killerCount = killerCountMax;
killerRoom = -1;

if (escapes == 0)
    scrWin(global.GARDEN_WIN);

escapes += 1;

if (killerMeet == 4)
    killerTime = min(killerTimeMax * 4, killerTimeMax * escapes);
else
    killerTime = killerTimeMax;
