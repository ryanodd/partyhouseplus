if (!instance_exists(o09__Game))
    exit;

if (hp < 1)
    o09__Game.bossDied = true;

scr09_EndStage();
