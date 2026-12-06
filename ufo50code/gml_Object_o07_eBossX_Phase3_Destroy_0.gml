instance_create(3344, 1936, o07_SaveShell);
instance_create(3360, 1936, o07_SaveStation);
o07__Game.bossActive = false;
o07__Game.state = 100;
o07__Game.alarm[10] = 240;
ds_list_destroy(moveList);
