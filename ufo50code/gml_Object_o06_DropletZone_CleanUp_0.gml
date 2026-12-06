if (ds_exists(dropletListX, ds_type_list))
{
    ds_list_destroy(dropletListX);
    dropletListX = -1;
}

if (ds_exists(dropletListY, ds_type_list))
{
    ds_list_destroy(dropletListY);
    dropletListY = -1;
}

if (ds_exists(dropletChosen, ds_type_list))
{
    ds_list_destroy(dropletChosen);
    dropletChosen = -1;
}
