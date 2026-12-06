ox = 0;
oy = 0;
si = 3;
sirange = 3;
visRangeMax = 3;
visRangeMin = 0;

if (o35_Game.currentEnviron == 1)
{
    si = 71;
    visRangeMax = 2;
    sirange = 2;
}

if (o35_Game.currentEnviron == 2)
{
    si = 77;
    visRangeMax = 2;
    sirange = 2;
}

isWall = false;
canMove = true;
used = false;
interactName[0] = scrString("examine_chest");
interactRange = 0;
contain_specific = -100;

if (o35_Game.currentFloor > 0)
{
    contain_specific = ds_list_find_value(o35_Game.lootTable, 0);
    ds_list_delete(o35_Game.lootTable, 0);
    ds_list_add(o35_Game.lootTable, contain_specific);
}
else
{
    contain_specific = UnknownEnum.Value_37;
}

debugSeen = false;

enum UnknownEnum
{
    Value_37 = 37
}
