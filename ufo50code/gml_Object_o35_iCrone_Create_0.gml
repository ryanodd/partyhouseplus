ox = 0;
oy = 0;
si = 16;
sirange = 4;
visRangeMax = 3;
visRangeMin = 0;
isWall = false;
canMove = false;
used = false;
interactRange = 0;
interactName[0] = scrString("crone_trade_prompt");
interactName[1] = scrString("crone_steal_prompt");
itemList = ds_list_create();

switch (o35_Game.currentFloor)
{
    case 0:
    case 1:
        ds_list_set(itemList, 0, scrChoose(UnknownEnum.Value_37, UnknownEnum.Value_34, UnknownEnum.Value_37, UnknownEnum.Value_34));
        ds_list_set(itemList, 1, scrChoose(UnknownEnum.Value_5, UnknownEnum.Value_15, UnknownEnum.Value_1, UnknownEnum.Value_8, UnknownEnum.Value_16));
        ds_list_set(itemList, 2, scrChoose(UnknownEnum.Value_28, UnknownEnum.Value_28, UnknownEnum.Value_28));
        ds_list_set(itemList, 3, scrChoose(UnknownEnum.Value_41, UnknownEnum.Value_45, UnknownEnum.Value_39));
        break;
    
    case 2:
        ds_list_set(itemList, 0, scrChoose(UnknownEnum.Value_37, UnknownEnum.Value_34, UnknownEnum.Value_37, UnknownEnum.Value_34));
        ds_list_set(itemList, 1, scrChoose(UnknownEnum.Value_5, UnknownEnum.Value_15, UnknownEnum.Value_1, UnknownEnum.Value_8, UnknownEnum.Value_16));
        ds_list_set(itemList, 2, scrChoose(UnknownEnum.Value_44, UnknownEnum.Value_41, UnknownEnum.Value_42));
        ds_list_set(itemList, 3, scrChoose(UnknownEnum.Value_43, UnknownEnum.Value_45, UnknownEnum.Value_39));
        break;
    
    case 3:
        ds_list_set(itemList, 0, scrChoose(UnknownEnum.Value_37, UnknownEnum.Value_34, UnknownEnum.Value_36, UnknownEnum.Value_37));
        ds_list_set(itemList, 1, scrChoose(UnknownEnum.Value_5, UnknownEnum.Value_23, UnknownEnum.Value_1, UnknownEnum.Value_8, UnknownEnum.Value_21));
        ds_list_set(itemList, 2, scrChoose(UnknownEnum.Value_44, UnknownEnum.Value_41, UnknownEnum.Value_42));
        ds_list_set(itemList, 3, scrChoose(UnknownEnum.Value_43, UnknownEnum.Value_45, UnknownEnum.Value_39));
        break;
    
    case 4:
        ds_list_set(itemList, 0, UnknownEnum.Value_29);
        ds_list_set(itemList, 1, scrChoose(UnknownEnum.Value_5, UnknownEnum.Value_23, UnknownEnum.Value_1, UnknownEnum.Value_8, UnknownEnum.Value_21));
        ds_list_set(itemList, 2, scrChoose(UnknownEnum.Value_44, UnknownEnum.Value_41, UnknownEnum.Value_42));
        ds_list_set(itemList, 3, scrChoose(UnknownEnum.Value_43, UnknownEnum.Value_45, UnknownEnum.Value_39));
        break;
    
    case 5:
    case 6:
    default:
        ds_list_set(itemList, 0, scrChoose(UnknownEnum.Value_37, UnknownEnum.Value_34, UnknownEnum.Value_36, UnknownEnum.Value_37));
        ds_list_set(itemList, 1, scrChoose(UnknownEnum.Value_43, UnknownEnum.Value_24, UnknownEnum.Value_50, UnknownEnum.Value_47, UnknownEnum.Value_25));
        ds_list_set(itemList, 2, scrChoose(UnknownEnum.Value_50, UnknownEnum.Value_47, UnknownEnum.Value_42));
        ds_list_set(itemList, 3, scrChoose(UnknownEnum.Value_43, UnknownEnum.Value_45, UnknownEnum.Value_39));
        break;
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_5 = 5,
    Value_8 = 8,
    Value_15 = 15,
    Value_16,
    Value_21 = 21,
    Value_23 = 23,
    Value_24,
    Value_25,
    Value_28 = 28,
    Value_29,
    Value_34 = 34,
    Value_36 = 36,
    Value_37,
    Value_39 = 39,
    Value_41 = 41,
    Value_42,
    Value_43,
    Value_44,
    Value_45,
    Value_47 = 47,
    Value_50 = 50
}
