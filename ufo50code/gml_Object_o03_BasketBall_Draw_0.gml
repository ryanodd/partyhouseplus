if (!init)
    exit;

if ((spawnInvis % 6) > 3)
    exit;

if ((dflash % 10) < 5)
    draw_self();

if (dflash > 0)
    dflash--;
