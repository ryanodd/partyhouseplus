if (ds_list_size(itemList) < 4)
{
    ds_list_add(itemList, scrChoose(UnknownEnum.Value_37, UnknownEnum.Value_34, UnknownEnum.Value_36, UnknownEnum.Value_33, UnknownEnum.Value_43, UnknownEnum.Value_39, UnknownEnum.Value_8, UnknownEnum.Value_7, UnknownEnum.Value_24, UnknownEnum.Value_46));
    interactName[0] = scrString("crone_trade_prompt");
    interactName[1] = scrString("crone_steal_prompt");
}

enum UnknownEnum
{
    Value_7 = 7,
    Value_8,
    Value_24 = 24,
    Value_33 = 33,
    Value_34,
    Value_36 = 36,
    Value_37,
    Value_39 = 39,
    Value_43 = 43,
    Value_46 = 46
}
