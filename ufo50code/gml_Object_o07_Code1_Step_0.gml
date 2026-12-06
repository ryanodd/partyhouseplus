if (scr07_CheckEnemyFreeze(false, false, false))
    exit;

if (!activated && o07__Game.codes[num] > 0)
{
    alarm[0] = activateTimer;
    activated = true;
}
