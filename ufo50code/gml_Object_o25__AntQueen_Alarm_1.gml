if (o25__Game.substate == -1 || o25__Game.substate == 100)
    exit;

if (type == 0 && !instance_exists(o25_Player))
    instance_create(x, y + 16, o25_Player);
else if (type == 1 && !instance_exists(o25_PlayerR))
    instance_create(x, y + 16, o25_PlayerR);
