if (!setup)
{
    scr12_SetupPlayers();
    setup = true;
}

if (instance_exists(o12__Game))
    height = o12__Game.partyHeight;
