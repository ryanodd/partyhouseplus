if (ds_exists(string_offsets, ds_type_map))
{
    ds_map_destroy(string_offsets);
    string_offsets = -1;
}
