function scr35_UpdateLoot(arg0)
{
    switch (arg0)
    {
        case 0:
            ds_list_add(lootTable, UnknownEnum.Value_39, UnknownEnum.Value_39);
            break;
        
        case 1:
            ds_list_add(lootTable, UnknownEnum.Value_1, UnknownEnum.Value_2, UnknownEnum.Value_5, UnknownEnum.Value_27);
            ds_list_add(lootTable, UnknownEnum.Value_15, UnknownEnum.Value_16, UnknownEnum.Value_17, UnknownEnum.Value_19);
            var _f = ds_list_create();
            ds_list_add(_f, UnknownEnum.Value_37, UnknownEnum.Value_33, UnknownEnum.Value_36, UnknownEnum.Value_34, UnknownEnum.Value_35, UnknownEnum.Value_38);
            scrShuffle(_f);
            
            repeat (3)
            {
                ds_list_add(lootTable, ds_list_find_value(_f, 0));
                ds_list_delete(_f, 0);
            }
            
            ds_list_destroy(_f);
            ds_list_add(lootTable, UnknownEnum.Value_40);
            ds_list_add(lootTable, -40, -60);
            scrShuffle(lootTable);
            break;
        
        case 3:
            ds_list_add(lootTable, UnknownEnum.Value_6, UnknownEnum.Value_8, UnknownEnum.Value_9, UnknownEnum.Value_10);
            ds_list_add(lootTable, UnknownEnum.Value_16, UnknownEnum.Value_23);
            ds_list_add(lootTable, UnknownEnum.Value_29, UnknownEnum.Value_28);
            var _f = ds_list_create();
            ds_list_add(_f, UnknownEnum.Value_37, UnknownEnum.Value_33, UnknownEnum.Value_36, UnknownEnum.Value_34, UnknownEnum.Value_35, UnknownEnum.Value_38);
            scrShuffle(_f);
            
            repeat (3)
            {
                ds_list_add(lootTable, ds_list_find_value(_f, 0));
                ds_list_delete(_f, 0);
            }
            
            ds_list_destroy(_f);
            ds_list_add(lootTable, UnknownEnum.Value_40, UnknownEnum.Value_39);
            ds_list_add(lootTable, -60, -80);
            scrShuffle(lootTable);
            break;
        
        case 5:
            ds_list_add(lootTable, UnknownEnum.Value_7);
            ds_list_add(lootTable, UnknownEnum.Value_25, UnknownEnum.Value_24);
            var _f = ds_list_create();
            ds_list_add(_f, UnknownEnum.Value_37, UnknownEnum.Value_33, UnknownEnum.Value_36, UnknownEnum.Value_34, UnknownEnum.Value_35, UnknownEnum.Value_38);
            scrShuffle(_f);
            
            repeat (3)
            {
                ds_list_add(lootTable, ds_list_find_value(_f, 0));
                ds_list_delete(_f, 0);
            }
            
            ds_list_destroy(_f);
            ds_list_add(lootTable, UnknownEnum.Value_40);
            ds_list_add(lootTable, -80, -100);
            scrShuffle(lootTable);
            break;
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_5 = 5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_15 = 15,
    Value_16,
    Value_17,
    Value_19 = 19,
    Value_23 = 23,
    Value_24,
    Value_25,
    Value_27 = 27,
    Value_28,
    Value_29,
    Value_33 = 33,
    Value_34,
    Value_35,
    Value_36,
    Value_37,
    Value_38,
    Value_39,
    Value_40
}
