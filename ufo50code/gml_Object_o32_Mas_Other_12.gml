with (o32_Player)
    instance_destroy();

with (o32__enemyPar)
    instance_destroy();

with (o32_eOnionMonster)
    instance_destroy();

with (o32_Dude)
    instance_destroy();

with (o32_Hydrant)
    instance_destroy();

with (o32_FxRain)
    instance_destroy();

with (o32_Powerup)
    event_user(USER_RESET);

with (o32_HazardBlock)
    event_user(USER_RESET);

with (o32_Bush)
    event_user(USER_RESET);

if (ds_exists(ds_delivery_log, ds_type_list))
    ds_list_clear(ds_delivery_log);
