if (ds_exists(sortMap, ds_type_map))
{
    ds_map_destroy(sortMap);
    sortMap = -1;
}

if (ds_exists(sortCategory, ds_type_list))
{
    ds_list_destroy(sortCategory);
    sortCategory = -1;
}
