if (ds_exists(MAP, ds_type_grid))
{
    ds_grid_destroy(MAP);
    MAP = -1;
}

if (ds_exists(spawn_list, ds_type_list))
{
    ds_list_destroy(spawn_list);
    spawn_list = -1;
}
