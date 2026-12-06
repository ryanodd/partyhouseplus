if (hp < 1 && o09__Game.sector == 11 && o09__Game.state >= 0 && o09__Game.state < 300 && !o09__Game.survivalMode)
    o09__Game.bossDied = true;

event_inherited();
