if (!verify(o50_Game))
{
    instance_destroy();
    exit;
}

for (var i = 0; i < o50_Game.NUM_UNITS; i++)
{
    units[i] = 0;
    unitFlashTimer[i] = 0;
}

for (var i = 0; i < o50_Game.NUM_BUILDINGS; i++)
    buildings[i] = 0;

owner = false;
revealed = false;
frozen = false;
terrain = o50_Game.GRASS;
sparkleTimer = 0;

for (var i = 0; i < o50_Game.NUM_RESOURCES; i++)
    resources[i] = 0;
