if (!instance_exists(o09__Game))
    exit;

obj = instance_create(x, y, o09__eGrunt);

if (o09__Game.sector == 16)
    obj.countsAsKill = false;

instance_destroy();
