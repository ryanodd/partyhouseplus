with (tmpObj)
    instance_destroy();

with (o41_MiniPlatform)
    instance_destroy();

if (ds_exists(throwBag, ds_type_list))
    ds_list_destroy(throwBag);

throwBag = -1;
sprite_delete(mask);
