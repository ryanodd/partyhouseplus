if (!instance_exists(o09__Game))
    exit;

if ((o09__Game.numPlayers == 1 && o09__Game.waveBest > 0) || (o09__Game.numPlayers == 2 && o09__Game.waveBest2P > 0))
    visible = true;
